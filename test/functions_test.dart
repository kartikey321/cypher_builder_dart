import 'package:cypher_builder/cypher_builder.dart';
import 'package:test/test.dart';

void main() {
  final env = CypherEnvironment();
  final v = Variable();

  group('Aggregation functions', () {
    test('count(*)', () => expect(count('*').getCypher(env), 'count(*)'));
    test('count(expr)', () => expect(count(v).getCypher(env), 'count(var0)'));
    test('count distinct', () {
      expect(count(v).distinct().getCypher(env), 'count(DISTINCT var0)');
    });
    test('min', () => expect(min(v).getCypher(env), 'min(var0)'));
    test('max', () => expect(max(v).getCypher(env), 'max(var0)'));
    test('avg', () => expect(avg(v).getCypher(env), 'avg(var0)'));
    test('sum', () => expect(sum(v).getCypher(env), 'sum(var0)'));
    test('collect', () => expect(collect(v).getCypher(env), 'collect(var0)'));
    test('stDev', () => expect(stDev(v).getCypher(env), 'stDev(var0)'));
    test('stDevP', () => expect(stDevP(v).getCypher(env), 'stDevP(var0)'));
  });

  group('String functions', () {
    final s = Literal('hello');
    test('toLower', () => expect(toLower(s).getCypher(env), "toLower('hello')"));
    test('toUpper', () => expect(toUpper(s).getCypher(env), "toUpper('hello')"));
    test('trim', () => expect(trim(s).getCypher(env), "trim('hello')"));
    test('substring', () {
      expect(substring(s, Literal(0), Literal(3)).getCypher(env), "substring('hello', 0, 3)");
    });
    test('replace', () {
      expect(replace(s, Literal('l'), Literal('r')).getCypher(env),
          "replace('hello', 'l', 'r')");
    });
    test('split', () {
      expect(split(s, Literal(',')).getCypher(env), "split('hello', ',')");
    });
    test('reverse', () => expect(reverse(s).getCypher(env), "reverse('hello')"));
    test('cypherToString', () {
      expect(cypherToString(Literal(42)).getCypher(env), 'toString(42)');
    });
  });

  group('Math functions', () {
    final n = Literal(4);
    test('abs', () => expect(abs(n).getCypher(env), 'abs(4)'));
    test('ceil', () => expect(ceil(n).getCypher(env), 'ceil(4)'));
    test('floor', () => expect(floor(n).getCypher(env), 'floor(4)'));
    test('sqrt', () => expect(sqrt(n).getCypher(env), 'sqrt(4)'));
    test('rand', () => expect(rand().getCypher(env), 'rand()'));
    test('pi', () => expect(pi().getCypher(env), 'pi()'));
    test('e', () => expect(e().getCypher(env), 'e()'));
    test('round with precision', () {
      expect(round(n, Literal(2)).getCypher(env), 'round(4, 2)');
    });
    test('sin', () => expect(sin(n).getCypher(env), 'sin(4)'));
    test('log', () => expect(log(n).getCypher(env), 'log(4)'));
  });

  group('Scalar functions', () {
    test('coalesce', () {
      expect(coalesce(cypherNull, [Literal(42)]).getCypher(env), 'coalesce(NULL, 42)');
    });
    test('size', () => expect(size(v).getCypher(env), 'size(var0)'));
    test('toInteger', () => expect(toInteger(Literal('42')).getCypher(env), "toInteger('42')"));
    test('toFloat', () => expect(toFloat(Literal('3.14')).getCypher(env), "toFloat('3.14')"));
    test('toBoolean', () => expect(toBoolean(Literal('true')).getCypher(env), "toBoolean('true')"));
    test('randomUUID', () => expect(randomUUID().getCypher(env), 'randomUUID()'));
    test('timestamp', () => expect(timestamp().getCypher(env), 'timestamp()'));
    test('elementId', () => expect(elementId(v).getCypher(env), 'elementId(var0)'));
    test('nullIf', () {
      expect(nullIf(Literal(1), Literal(1)).getCypher(env), 'nullIf(1, 1)');
    });
  });

  group('List functions', () {
    test('keys', () => expect(keys(v).getCypher(env), 'keys(var0)'));
    test('labels', () => expect(labels(v).getCypher(env), 'labels(var0)'));
    test('tail', () => expect(tail(v).getCypher(env), 'tail(var0)'));
    test('range', () {
      expect(range(Literal(1), Literal(10)).getCypher(env), 'range(1, 10)');
    });
    test('range with step', () {
      expect(range(Literal(0), Literal(10), Literal(2)).getCypher(env), 'range(0, 10, 2)');
    });
  });

  group('Custom function', () {
    test('arbitrary function call', () {
      final fn = CypherFunction('myFunc', [Literal('arg1'), Literal(42)]);
      expect(fn.getCypher(env), "myFunc('arg1', 42)");
    });
  });
}
