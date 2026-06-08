import 'package:cypher_builder/cypher_builder.dart';
import 'package:test/test.dart';

void main() {
  group('Pattern', () {
    test('anonymous node', () {
      final p = Pattern();
      final env = CypherEnvironment();
      expect(p.getCypher(env), '()');
    });

    test('node with variable', () {
      final n = NodeRef();
      final p = Pattern(node: n);
      final env = CypherEnvironment();
      expect(p.getCypher(env), '(this0)');
    });

    test('node with label', () {
      final n = NodeRef();
      final p = Pattern(node: n, options: const NodePatternOptions(labels: ['Movie']));
      final env = CypherEnvironment();
      expect(p.getCypher(env), '(this0:Movie)');
    });

    test('node with multiple labels', () {
      final n = NodeRef();
      final p = Pattern(
        node: n,
        options: const NodePatternOptions(labels: ['Movie', 'Film']),
      );
      final env = CypherEnvironment();
      expect(p.getCypher(env), '(this0:Movie:Film)');
    });

    test('node with properties', () {
      final n = NodeRef();
      final p = Pattern(
        node: n,
        options: NodePatternOptions(properties: {'title': Literal('Inception')}),
      );
      final env = CypherEnvironment();
      expect(p.getCypher(env), "(this0 {title: 'Inception'})");
    });

    test('relationship pattern right direction', () {
      final a = NodeRef();
      final b = NodeRef();
      final p = Pattern(node: a)
          .related(options: const RelationshipPatternOptions(type: 'ACTED_IN'))
          .to(node: b);
      final env = CypherEnvironment();
      expect(p.getCypher(env), '(this0)-[:ACTED_IN]->(this1)');
    });

    test('relationship pattern left direction', () {
      final a = NodeRef();
      final b = NodeRef();
      final p = Pattern(node: a)
          .related(
            options: const RelationshipPatternOptions(
              type: 'ACTED_IN',
              direction: RelationshipDirection.left,
            ),
          )
          .to(node: b);
      final env = CypherEnvironment();
      expect(p.getCypher(env), '(this0)<-[:ACTED_IN]-(this1)');
    });

    test('relationship pattern undirected', () {
      final a = NodeRef();
      final b = NodeRef();
      final p = Pattern(node: a)
          .related(
            options: const RelationshipPatternOptions(
              type: 'ACTED_IN',
              direction: RelationshipDirection.undirected,
            ),
          )
          .to(node: b);
      final env = CypherEnvironment();
      expect(p.getCypher(env), '(this0)-[:ACTED_IN]-(this1)');
    });

    test('relationship with variable', () {
      final a = NodeRef();
      final r = RelationshipRef();
      final b = NodeRef();
      final p = Pattern(node: a)
          .related(
            rel: r,
            options: const RelationshipPatternOptions(type: 'ACTED_IN'),
          )
          .to(node: b);
      final env = CypherEnvironment();
      expect(p.getCypher(env), '(this0)-[this1:ACTED_IN]->(this2)');
    });

    test('variable length relationship', () {
      final a = NodeRef();
      final b = NodeRef();
      final p = Pattern(node: a)
          .related(
            options: RelationshipPatternOptions(
              type: 'KNOWS',
              length: RangeLength(min: 1, max: 3),
            ),
          )
          .to(node: b);
      final env = CypherEnvironment();
      expect(p.getCypher(env), '(this0)-[:KNOWS*1..3]->(this1)');
    });

    test('any-length relationship', () {
      final a = NodeRef();
      final b = NodeRef();
      final p = Pattern(node: a)
          .related(
            options: RelationshipPatternOptions(
              type: 'KNOWS',
              length: AnyLength(),
            ),
          )
          .to(node: b);
      final env = CypherEnvironment();
      expect(p.getCypher(env), '(this0)-[:KNOWS*]->(this1)');
    });
  });
}
