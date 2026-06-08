import 'package:cypher_builder/cypher_builder.dart';
import 'package:test/test.dart';

void main() {
  final env = CypherEnvironment();

  group('ListExpr', () {
    test('empty list', () {
      expect(ListExpr([]).getCypher(env), '[]');
    });

    test('list of literals', () {
      final l = ListExpr([Literal(1), Literal(2), Literal(3)]);
      expect(l.getCypher(env), '[1, 2, 3]');
    });

    test('list index', () {
      final l = ListExpr([Literal(1), Literal(2)]);
      expect(l.index(0).getCypher(env), '[1, 2][0]');
    });

    test('list range', () {
      final l = ListExpr([Literal(1), Literal(2), Literal(3)]);
      expect(l.range(0, 2).getCypher(env), '[1, 2, 3][0..2]');
    });
  });

  group('ListIndex', () {
    test('variable index access', () {
      final v = Variable();
      final e = CypherEnvironment();
      expect(ListIndex(v, 0).getCypher(e), 'var0[0]');
    });
  });

  group('ListRange', () {
    test('variable range access', () {
      final v = Variable();
      final e = CypherEnvironment();
      expect(ListRange(v, 1, 3).getCypher(e), 'var0[1..3]');
    });
  });

  group('ListComprehension', () {
    test('basic comprehension', () {
      final v = Variable();
      final list = ListExpr([Literal(1), Literal(2), Literal(3)]);
      final e = CypherEnvironment();
      final lc = ListComprehension(v).inList(list);
      expect(lc.getCypher(e), '[var0 IN [1, 2, 3]]');
    });

    test('comprehension with where', () {
      final v = Variable();
      final list = Variable();
      final e = CypherEnvironment();
      final lc = ListComprehension(v)
          .inList(list)
          .where(gt(v, Literal(0)));
      expect(lc.getCypher(e), '[var0 IN var1 WHERE var0 > 0]');
    });

    test('comprehension with map', () {
      final v = Variable();
      final list = Variable();
      final e = CypherEnvironment();
      final lc = ListComprehension(v)
          .inList(list)
          .map(v.property('name'));
      expect(lc.getCypher(e), '[var0 IN var1 | var0.name]');
    });

    test('comprehension throws without inList', () {
      final v = Variable();
      expect(() => ListComprehension(v).getCypher(env), throwsStateError);
    });
  });

  group('MapExpr', () {
    test('empty map', () {
      expect(MapExpr().getCypher(env), '{}');
    });

    test('map with values', () {
      final m = MapExpr({'title': Literal('Inception'), 'year': Literal(2010)});
      expect(m.getCypher(env), "{ title: 'Inception', year: 2010 }");
    });

    test('set adds entry', () {
      final m = MapExpr();
      m.set('key', Literal('val'));
      expect(m.getCypher(env), "{ key: 'val' }");
    });
  });

  group('MapProjection', () {
    test('single field projection', () {
      final n = NodeRef();
      final e = CypherEnvironment();
      final mp = MapProjection(n, projection: ['title']);
      expect(mp.getCypher(e), 'this0 { .title }');
    });

    test('multiple fields', () {
      final n = NodeRef();
      final e = CypherEnvironment();
      final mp = MapProjection(n, projection: ['title', 'year']);
      expect(mp.getCypher(e), 'this0 { .title, .year }');
    });

    test('star projection', () {
      final n = NodeRef();
      final e = CypherEnvironment();
      final mp = MapProjection(n, star: true);
      expect(mp.getCypher(e), 'this0 { .* }');
    });

    test('projection with extra values', () {
      final n = NodeRef();
      final e = CypherEnvironment();
      final mp = MapProjection(n,
          projection: ['title'],
          extraValues: {'count': Literal(1)});
      expect(mp.getCypher(e), 'this0 { .title, count: 1 }');
    });
  });

  group('CaseExpr', () {
    test('simple case', () {
      final v = Variable();
      final e = CypherEnvironment();
      final c = CaseExpr()
          .when(eq(v, Literal(1)))
          .then(Literal('one'))
          .when(eq(v, Literal(2)))
          .then(Literal('two'))
          .orElse(Literal('other'));
      expect(c.getCypher(e), "CASE\nWHEN var0 = 1 THEN 'one'\nWHEN var0 = 2 THEN 'two'\nELSE 'other'\nEND");
    });

    test('case with comparator', () {
      final v = Variable();
      final e = CypherEnvironment();
      final c = CaseExpr(v)
          .when(Literal(1))
          .then(Literal('one'));
      expect(c.getCypher(e), "CASE var0\nWHEN 1 THEN 'one'\nEND");
    });
  });

  group('ConcatOp', () {
    test('string concatenation', () {
      final a = Literal('hello');
      final b = Literal(' world');
      expect(concat(a, b).getCypher(env), "'hello' + ' world'");
    });
  });

  group('ExistsExpr', () {
    test('exists subquery', () {
      final n = NodeRef();
      final q = MatchClause([Pattern(node: n, options: const NodePatternOptions(labels: ['Movie']))]);
      final e = CypherEnvironment();
      final exists = ExistsExpr(q);
      expect(exists.getCypher(e), 'EXISTS {\n  MATCH (this0:Movie)\n}');
    });
  });
}
