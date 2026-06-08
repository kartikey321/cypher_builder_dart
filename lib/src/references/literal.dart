import '../cypher_compilable.dart';
import '../environment.dart';
import '../utils/escape.dart';

typedef LiteralValue = Object?; // String | num | bool | null | List

class Literal implements CypherCompilable {
  final LiteralValue value;

  const Literal(this.value);

  @override
  String getCypher(CypherEnvironment env) => _formatValue(value);

  String _formatValue(LiteralValue v) {
    if (v is String) return escapeLiteral(v);
    if (v == null) return 'NULL';
    if (v is List) {
      final parts = v.map(_formatValue).join(', ');
      return '[$parts]';
    }
    return '$v';
  }
}

const cypherNull = Literal(null);
const cypherTrue = Literal(true);
const cypherFalse = Literal(false);
