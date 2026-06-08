import 'package:cypher_builder/cypher_builder.dart';
import 'package:test/test.dart';

void main() {
  group('SET sub-clause', () {
    test('set property via match', () {
      final n = NodeRef();
      final q = MatchClause([Pattern(node: n, options: const NodePatternOptions(labels: ['Movie']))])
          .set([(n.property('title'), Literal('Updated'))]);
      expect(q.build().cypher, "MATCH (this0:Movie)\nSET this0.title = 'Updated'");
    });
  });

  group('DELETE sub-clause', () {
    test('delete node via match', () {
      final n = NodeRef();
      final q = MatchClause([Pattern(node: n)])
          .delete([n]);
      expect(q.build().cypher, 'MATCH (this0)\nDELETE this0');
    });

    test('detach delete', () {
      final n = NodeRef();
      final q = MatchClause([Pattern(node: n)])
          .delete([n], detach: true);
      expect(q.build().cypher, 'MATCH (this0)\nDETACH DELETE this0');
    });
  });

  group('REMOVE sub-clause', () {
    test('remove property', () {
      final n = NodeRef();
      final q = MatchClause([Pattern(node: n)])
          .remove([n.property('name')]);
      expect(q.build().cypher, 'MATCH (this0)\nREMOVE this0.name');
    });
  });

  group('ORDER BY / LIMIT / SKIP', () {
    test('order by asc', () {
      final n = NodeRef();
      final q = MatchClause([Pattern(node: n)])
          .returnClause([n])
          .orderBy([(n.property('name'), Order.asc)]);
      expect(q.build().cypher, 'MATCH (this0)\nRETURN this0\nORDER BY this0.name ASC');
    });

    test('order by desc', () {
      final n = NodeRef();
      final q = MatchClause([Pattern(node: n)])
          .returnClause([n])
          .orderBy([(n.property('year'), Order.desc)]);
      expect(q.build().cypher, 'MATCH (this0)\nRETURN this0\nORDER BY this0.year DESC');
    });

    test('limit', () {
      final n = NodeRef();
      final q = MatchClause([Pattern(node: n)])
          .returnClause([n])
          .limit(10);
      expect(q.build().cypher, 'MATCH (this0)\nRETURN this0\nLIMIT 10');
    });

    test('skip', () {
      final n = NodeRef();
      final q = MatchClause([Pattern(node: n)])
          .returnClause([n])
          .skip(5);
      expect(q.build().cypher, 'MATCH (this0)\nRETURN this0\nSKIP 5');
    });

    test('order by + limit + skip', () {
      final n = NodeRef();
      final q = MatchClause([Pattern(node: n)])
          .returnClause([n])
          .orderBy([(n.property('name'), Order.asc)])
          .skip(10)
          .limit(5);
      expect(
        q.build().cypher,
        'MATCH (this0)\nRETURN this0\nORDER BY this0.name ASC\nSKIP 10\nLIMIT 5',
      );
    });
  });

  group('UNION', () {
    test('union two queries', () {
      final a = NodeRef();
      final b = NodeRef();
      // Keep reference to the root MatchClause — returnClause chains onto it
      final q1 = MatchClause([Pattern(node: a, options: const NodePatternOptions(labels: ['Movie']))]);
      q1.returnClause([a.property('title')]);
      final q2 = MatchClause([Pattern(node: b, options: const NodePatternOptions(labels: ['Series']))]);
      q2.returnClause([b.property('title')]);
      final union = UnionClause(q1, q2);
      expect(
        union.build().cypher,
        'MATCH (this0:Movie)\nRETURN this0.title\nUNION\nMATCH (this1:Series)\nRETURN this1.title',
      );
    });

    test('union all', () {
      final a = NodeRef();
      final b = NodeRef();
      final q1 = MatchClause([Pattern(node: a)]);
      q1.returnClause([a]);
      final q2 = MatchClause([Pattern(node: b)]);
      q2.returnClause([b]);
      final union = UnionClause(q1, q2, all: true);
      expect(union.build().cypher, contains('UNION ALL'));
    });
  });

  group('MATCH with create/merge chaining', () {
    test('match then create', () {
      final a = NodeRef();
      final b = NodeRef();
      final q = MatchClause([Pattern(node: a, options: const NodePatternOptions(labels: ['Person']))])
          .create(Pattern(node: b, options: const NodePatternOptions(labels: ['Movie'])))
          .returnClause([b]);
      expect(
        q.build().cypher,
        'MATCH (this0:Person)\nCREATE (this1:Movie)\nRETURN this1',
      );
    });
  });
}
