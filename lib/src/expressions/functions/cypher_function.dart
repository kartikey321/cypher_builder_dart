import '../../cypher_ast_node.dart';
import '../../cypher_compilable.dart';
import '../../environment.dart';

class CypherFunction extends CypherASTNode {
  final String name;
  final List<CypherCompilable> _params = [];

  CypherFunction(this.name, [List<CypherCompilable> params = const []]) {
    for (final p in params) {
      addParam(p);
    }
  }

  void addParam(CypherCompilable param) {
    _params.add(param);
    addChildren([param]);
  }

  String serializeParams(CypherEnvironment env) =>
      _params.map((p) => p.getCypher(env)).join(', ');

  @override
  String getCypher(CypherEnvironment env) => '$name(${serializeParams(env)})';
}

class CypherAggregationFunction extends CypherFunction {
  bool _distinct = false;
  final bool _hasStar;

  CypherAggregationFunction(super.name, List<Object> params)
      : _hasStar = params.contains('*') {
    for (final p in params) {
      if (p is CypherCompilable) addParam(p);
    }
  }

  CypherAggregationFunction distinct() {
    if (_hasStar) throw StateError('count(*) is not supported with DISTINCT');
    _distinct = true;
    return this;
  }

  @override
  String getCypher(CypherEnvironment env) {
    final argsStr = _hasStar ? '*' : serializeParams(env);
    final distinctStr = _distinct ? 'DISTINCT ' : '';
    return '$name($distinctStr$argsStr)';
  }
}
