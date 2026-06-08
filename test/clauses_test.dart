import 'package:cypher_builder/cypher_builder.dart';
import 'package:test/test.dart';

void main() {
  group('MatchClause', () {
    test('simple match with node', () {
      final n = NodeRef();
      final q = MatchClause([Pattern(node: n, options: const NodePatternOptions(labels: ['Movie']))]);
      final result = q.build();
      expect(result.cypher, 'MATCH (this0:Movie)');
      expect(result.params, isEmpty);
    });

    test('match with where predicate', () {
      final n = NodeRef();
      final q = MatchClause([Pattern(node: n, options: const NodePatternOptions(labels: ['Movie']))])
          .where(eq(n.property('released'), Param(1999)));
      final result = q.build();
      expect(result.cypher, 'MATCH (this0:Movie)\nWHERE this0.released = \$param0');
      expect(result.params, {'param0': 1999});
    });

    test('optional match', () {
      final n = NodeRef();
      final q = OptionalMatch([Pattern(node: n)]);
      expect(q.build().cypher, 'OPTIONAL MATCH (this0)');
    });

    test('match chained with return', () {
      final n = NodeRef();
      final q = MatchClause([Pattern(node: n, options: const NodePatternOptions(labels: ['Movie']))])
          .returnClause([n.property('title')]);
      final result = q.build();
      expect(result.cypher, 'MATCH (this0:Movie)\nRETURN this0.title');
    });

    test('match with multiple patterns', () {
      final a = NodeRef();
      final b = NodeRef();
      final q = MatchClause([Pattern(node: a), Pattern(node: b)]);
      final result = q.build();
      expect(result.cypher, 'MATCH\n  (this0),\n  (this1)');
    });

    test('chained match -> with -> match -> return', () {
      final n = NodeRef();
      final m = NodeRef();
      final q = MatchClause([Pattern(node: n, options: const NodePatternOptions(labels: ['Movie']))])
          .withClause([n])
          .match([Pattern(node: m, options: const NodePatternOptions(labels: ['Person']))])
          .returnClause([n, m]);
      final result = q.build();
      expect(result.cypher, 'MATCH (this0:Movie)\nWITH this0\nMATCH (this1:Person)\nRETURN this0, this1');
    });
  });

  group('ReturnClause', () {
    test('return single expression', () {
      final v = Variable();
      final q = ReturnClause([v]);
      final result = q.build();
      expect(result.cypher, 'RETURN var0');
    });

    test('return star', () {
      final q = ReturnClause(['*']);
      expect(q.build().cypher, 'RETURN *');
    });

    test('return with alias', () {
      final v = Variable();
      final q = ReturnClause([
        [v, 'alias']
      ]);
      expect(q.build().cypher, 'RETURN var0 AS alias');
    });

    test('return distinct', () {
      final v = Variable();
      final q = ReturnClause([v]).distinct();
      expect(q.build().cypher, 'RETURN DISTINCT var0');
    });

    test('return multiple columns', () {
      final a = Variable();
      final b = Variable();
      final q = ReturnClause([a, b]);
      expect(q.build().cypher, 'RETURN var0, var1');
    });
  });

  group('WithClause', () {
    test('with single variable', () {
      final v = Variable();
      final q = WithClause([v]).returnClause([v]);
      expect(q.build().cypher, 'WITH var0\nRETURN var0');
    });

    test('with distinct', () {
      final v = Variable();
      final q = WithClause([v]).distinct().returnClause([v]);
      expect(q.build().cypher, 'WITH DISTINCT var0\nRETURN var0');
    });

    test('with where', () {
      final v = Variable();
      final q = WithClause([v])
          .where(eq(v.property('name'), Literal('Alice')))
          .returnClause([v]);
      final result = q.build();
      expect(result.cypher, "WITH var0\nWHERE var0.name = 'Alice'\nRETURN var0");
    });
  });

  group('CreateClause', () {
    test('create node', () {
      final n = NodeRef();
      final q = CreateClause(Pattern(node: n, options: const NodePatternOptions(labels: ['Movie'])));
      expect(q.build().cypher, 'CREATE (this0:Movie)');
    });

    test('create with return', () {
      final n = NodeRef();
      final q = CreateClause(Pattern(node: n, options: const NodePatternOptions(labels: ['Person'])))
          .returnClause([n]);
      expect(q.build().cypher, 'CREATE (this0:Person)\nRETURN this0');
    });
  });

  group('MergeClause', () {
    test('simple merge', () {
      final n = NodeRef();
      final q = MergeClause(Pattern(node: n, options: const NodePatternOptions(labels: ['Movie'])));
      expect(q.build().cypher, 'MERGE (this0:Movie)');
    });

    test('merge with on create set', () {
      final n = NodeRef();
      final q = MergeClause(Pattern(node: n, options: const NodePatternOptions(labels: ['Movie'])))
          .onCreateSet([
        [n.property('title'), Literal('Inception')]
      ]);
      expect(q.build().cypher, "MERGE (this0:Movie)\nON CREATE SET this0.title = 'Inception'");
    });
  });

  group('UnwindClause', () {
    test('unwind list', () {
      final list = Literal([1, 2, 3]);
      final v = Variable();
      final q = UnwindClause(list, v).returnClause([v]);
      expect(q.build().cypher, 'UNWIND [1, 2, 3] AS var0\nRETURN var0');
    });
  });

  group('BuildConfig', () {
    test('cypher version prepended', () {
      final n = NodeRef();
      final q = MatchClause([Pattern(node: n)]);
      final result = q.build(config: const BuildConfig(cypherVersion: '5'));
      expect(result.cypher, 'CYPHER 5\nMATCH (this0)');
    });

    test('variable prefix', () {
      final n = NodeRef();
      final q = MatchClause([Pattern(node: n)]);
      final result = q.build(config: const BuildConfig(prefix: 'p_'));
      expect(result.cypher, 'MATCH (p_this0)');
    });
  });

  group('Full query integration', () {
    test('find movies with actors', () {
      final movie = NodeRef();
      final person = NodeRef();
      final rel = RelationshipRef();

      final pattern = Pattern(node: movie, options: const NodePatternOptions(labels: ['Movie']))
          .related(
            rel: rel,
            options: const RelationshipPatternOptions(type: 'ACTED_IN'),
          )
          .to(node: person, options: const NodePatternOptions(labels: ['Person']));

      final nameParam = Param('Keanu Reeves');
      final q = MatchClause([pattern])
          .where(eq(person.property('name'), nameParam))
          .returnClause([movie.property('title')]);

      final result = q.build();
      expect(
        result.cypher,
        'MATCH (this0:Movie)-[this1:ACTED_IN]->(this2:Person)\n'
        'WHERE this2.name = \$param0\n'
        'RETURN this0.title',
      );
      expect(result.params, {'param0': 'Keanu Reeves'});
    });

    test('create node and return', () {
      final n = NodeRef();
      final titleParam = Param('Inception');

      final q = CreateClause(
        Pattern(
          node: n,
          options: NodePatternOptions(
            labels: ['Movie'],
            properties: {'title': titleParam},
          ),
        ),
      ).returnClause([n]);

      final result = q.build();
      expect(result.cypher, 'CREATE (this0:Movie {title: \$param0})\nRETURN this0');
      expect(result.params, {'param0': 'Inception'});
    });
  });
}
