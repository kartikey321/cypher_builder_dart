import '../../cypher_compilable.dart';
import '../../environment.dart';
import '../../utils/escape.dart';

class MapExpr implements CypherCompilable {
  final Map<String, CypherCompilable> _map = {};

  MapExpr([Map<String, CypherCompilable> values = const {}]) {
    _map.addAll(values);
  }

  int get size => _map.length;

  void set(String key, CypherCompilable value) => _map[key] = value;

  void setAll(Map<String, CypherCompilable> values) => _map.addAll(values);

  @override
  String getCypher(CypherEnvironment env) {
    if (_map.isEmpty) return '{}';
    final entries = _map.entries
        .map((e) => '${escapeProperty(e.key)}: ${e.value.getCypher(env)}')
        .join(', ');
    return '{ $entries }';
  }
}
