import 'package:cypher_builder/cypher_builder.dart';
import 'package:test/test.dart';

void main() {
  group('Variable', () {
    test('generates sequential ids', () {
      final v1 = Variable();
      final v2 = Variable();
      final env = CypherEnvironment();
      expect(env.getReferenceId(v1), 'var0');
      expect(env.getReferenceId(v2), 'var1');
    });

    test('same variable returns same id', () {
      final v = Variable();
      final env = CypherEnvironment();
      expect(env.getReferenceId(v), env.getReferenceId(v));
    });

    test('getCypher returns escaped id', () {
      final v = Variable();
      final env = CypherEnvironment();
      expect(v.getCypher(env), 'var0');
    });

    test('property access generates PropertyRef', () {
      final v = Variable();
      final env = CypherEnvironment();
      final prop = v.property('name');
      expect(prop.getCypher(env), 'var0.name');
    });

    test('chained property access uses dot notation', () {
      final v = Variable();
      final env = CypherEnvironment();
      final prop = v.property('address').property('city');
      expect(prop.getCypher(env), 'var0.address.city');
    });
  });

  group('NamedVariable', () {
    test('uses given name as id', () {
      final v = NamedVariable('myNode');
      final env = CypherEnvironment();
      expect(v.getCypher(env), 'myNode');
    });

    test('backtick-escapes reserved id', () {
      final v = NamedVariable('where');
      final env = CypherEnvironment();
      expect(v.getCypher(env), '`where`');
    });
  });

  group('NodeRef', () {
    test('prefix is "this"', () {
      final n = NodeRef();
      final env = CypherEnvironment();
      expect(env.getReferenceId(n), 'this0');
    });

    test('NamedNode uses given name', () {
      final n = NamedNode('movie');
      final env = CypherEnvironment();
      expect(n.getCypher(env), 'movie');
    });
  });

  group('Param', () {
    test('getCypher returns \$param0 reference', () {
      final p = Param(42);
      final env = CypherEnvironment();
      expect(p.getCypher(env), '\$param0');
    });

    test('null param becomes NULL in cypher', () {
      final p = Param(null);
      final env = CypherEnvironment();
      expect(p.getCypher(env), 'NULL');
    });

    test('param value is stored in env params', () {
      final p = Param('hello');
      final env = CypherEnvironment();
      p.getCypher(env);
      expect(env.getParams(), {'param0': 'hello'});
    });

    test('multiple params get distinct keys', () {
      final p1 = Param(1);
      final p2 = Param(2);
      final env = CypherEnvironment();
      p1.getCypher(env);
      p2.getCypher(env);
      expect(env.getParams(), {'param0': 1, 'param1': 2});
    });

    test('NamedParam uses given name', () {
      final p = NamedParam('auth', 'secret');
      final env = CypherEnvironment();
      expect(p.getCypher(env), '\$auth');
      expect(env.getParams(), {'auth': 'secret'});
    });
  });

  group('Literal', () {
    test('string literal is single-quoted', () {
      final l = Literal('hello');
      expect(l.getCypher(CypherEnvironment()), "'hello'");
    });

    test('integer literal', () {
      expect(Literal(42).getCypher(CypherEnvironment()), '42');
    });

    test('boolean true literal', () {
      expect(Literal(true).getCypher(CypherEnvironment()), 'true');
    });

    test('null literal becomes NULL', () {
      expect(cypherNull.getCypher(CypherEnvironment()), 'NULL');
    });

    test('list literal', () {
      final l = Literal([1, 2, 3]);
      expect(l.getCypher(CypherEnvironment()), '[1, 2, 3]');
    });

    test('nested list literal', () {
      final l = Literal([1, [2, 3]]);
      expect(l.getCypher(CypherEnvironment()), '[1, [2, 3]]');
    });
  });
}
