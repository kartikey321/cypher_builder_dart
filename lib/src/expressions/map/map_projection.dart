import '../../cypher_compilable.dart';
import '../../environment.dart';
import '../../references/variable.dart';
import '../../utils/escape.dart';
import 'map_expr.dart';

class MapProjection implements CypherCompilable {
  final Variable _variable;
  final List<String> _projection;
  final Map<String, CypherCompilable> _extraValues = {};
  final bool _isStar;

  MapProjection(
    this._variable, {
    List<String> projection = const [],
    Map<String, CypherCompilable> extraValues = const {},
    bool star = false,
  })  : _projection = List.of(projection),
        _isStar = star {
    _extraValues.addAll(extraValues);
  }

  void addField(String field) => _projection.add(field);
  void addExtra(String key, CypherCompilable value) => _extraValues[key] = value;

  MapExpr toMap() {
    final fields = {
      for (final f in _projection) f: _variable.property(f),
      ..._extraValues,
    };
    return MapExpr(fields);
  }

  @override
  String getCypher(CypherEnvironment env) {
    final varStr = _variable.getCypher(env);
    final escaped = _projection.map((p) => '.${escapeProperty(p)}').toList();
    if (_isStar) escaped.insert(0, '.*');
    final projStr = escaped.join(', ');

    final extraStr = _extraValues.isEmpty
        ? ''
        : _extraValues.entries
            .map((e) => '${escapeProperty(e.key)}: ${e.value.getCypher(env)}')
            .join(', ');

    final comma = projStr.isNotEmpty && extraStr.isNotEmpty ? ', ' : '';
    return '$varStr { $projStr$comma$extraStr }';
  }
}
