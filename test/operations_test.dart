import 'package:cypher_builder/cypher_builder.dart';
import 'package:test/test.dart';

void main() {
  final env = CypherEnvironment();

  group('Comparison operators', () {
    final left = Literal('a');
    final right = Literal('b');

    test('eq', () => expect(eq(left, right).getCypher(env), "'a' = 'b'"));
    test('neq', () => expect(neq(left, right).getCypher(env), "'a' <> 'b'"));
    test('gt', () => expect(gt(left, right).getCypher(env), "'a' > 'b'"));
    test('gte', () => expect(gte(left, right).getCypher(env), "'a' >= 'b'"));
    test('lt', () => expect(lt(left, right).getCypher(env), "'a' < 'b'"));
    test('lte', () => expect(lte(left, right).getCypher(env), "'a' <= 'b'"));
    test('cypherIsNull', () => expect(cypherIsNull(left).getCypher(env), "'a' IS NULL"));
    test('cypherIsNotNull', () => expect(cypherIsNotNull(left).getCypher(env), "'a' IS NOT NULL"));
    test('inOp', () => expect(inOp(left, right).getCypher(env), "'a' IN 'b'"));
    test('cypherContains', () => expect(cypherContains(left, right).getCypher(env), "'a' CONTAINS 'b'"));
    test('cypherStartsWith', () => expect(cypherStartsWith(left, right).getCypher(env), "'a' STARTS WITH 'b'"));
    test('cypherEndsWith', () => expect(cypherEndsWith(left, right).getCypher(env), "'a' ENDS WITH 'b'"));
    test('cypherMatches', () => expect(cypherMatches(left, right).getCypher(env), "'a' =~ 'b'"));
  });

  group('Boolean operators', () {
    final t = Literal(true);
    final f = Literal(false);

    test('and with two predicates', () {
      final op = and([eq(t, t), eq(f, f)]);
      expect(op!.getCypher(env), '(true = true AND false = false)');
    });

    test('or with two predicates', () {
      final op = or([eq(t, t), eq(f, f)]);
      expect(op!.getCypher(env), '(true = true OR false = false)');
    });

    test('xor with two predicates', () {
      final op = xor([eq(t, t), eq(f, f)]);
      expect(op!.getCypher(env), '(true = true XOR false = false)');
    });

    test('not wraps in parentheses', () {
      final op = not(eq(t, t));
      expect(op.getCypher(env), 'NOT (true = true)');
    });

    test('not of and avoids double parentheses', () {
      final inner = and([eq(t, t), eq(f, f)]);
      final op = not(inner!);
      expect(op.getCypher(env), 'NOT (true = true AND false = false)');
    });

    test('and with single predicate returns that predicate', () {
      final inner = eq(t, t);
      final op = and([inner]);
      expect(op, same(inner));
    });

    test('and with empty list returns null', () {
      expect(and([]), null);
    });
  });

  group('Math operators', () {
    final a = Literal(1);
    final b = Literal(2);

    test('plus', () => expect(plus(a, b).getCypher(env), '1 + 2'));
    test('minus', () => expect(minus(a, b).getCypher(env), '1 - 2'));
    test('multiply', () => expect(multiply(a, b).getCypher(env), '1 * 2'));
    test('divide', () => expect(divide(a, b).getCypher(env), '1 / 2'));
    test('mod', () => expect(mod(a, b).getCypher(env), '1 % 2'));
    test('pow', () => expect(pow(a, b).getCypher(env), '1 ^ 2'));
  });
}
