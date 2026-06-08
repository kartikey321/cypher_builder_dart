import '../cypher_compilable.dart';
import '../environment.dart';
import '../references/variable.dart';
import '../utils/escape.dart';

abstract class PatternElement implements CypherCompilable {
  final Variable? variable;

  PatternElement(this.variable);

  String serializeProperties(Map<String, CypherCompilable> props, CypherEnvironment env) {
    if (props.isEmpty) return '';
    final entries = props.entries.map((e) {
      final key = escapeProperty(e.key);
      return '$key: ${e.value.getCypher(env)}';
    }).join(', ');
    return ' {$entries}';
  }
}
