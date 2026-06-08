import '../../cypher_compilable.dart';
import '../../environment.dart';
import '../../references/variable.dart';
import 'cypher_function.dart';

CypherFunction keys(CypherCompilable expr) => CypherFunction('keys', [expr]);
CypherFunction labels(CypherCompilable nodeRef) => CypherFunction('labels', [nodeRef]);
CypherFunction nodes(CypherCompilable path) => CypherFunction('nodes', [path]);
CypherFunction relationships(CypherCompilable path) => CypherFunction('relationships', [path]);
CypherFunction tail(CypherCompilable list) => CypherFunction('tail', [list]);
CypherFunction toBooleanList(CypherCompilable list) => CypherFunction('toBooleanList', [list]);
CypherFunction toFloatList(CypherCompilable list) => CypherFunction('toFloatList', [list]);
CypherFunction toIntegerList(CypherCompilable list) => CypherFunction('toIntegerList', [list]);
CypherFunction toStringList(CypherCompilable list) => CypherFunction('toStringList', [list]);

CypherFunction range(CypherCompilable start, CypherCompilable end,
    [CypherCompilable? step]) =>
    step != null
        ? CypherFunction('range', [start, end, step])
        : CypherFunction('range', [start, end]);

CypherFunction reduce(
  Variable accVariable,
  CypherCompilable defaultValue,
  Variable variable,
  CypherCompilable listExpr,
  CypherCompilable mapExpr,
) =>
    _ReduceFunction(accVariable, defaultValue, variable, listExpr, mapExpr);

class _ReduceFunction extends CypherFunction {
  final Variable _accVariable;
  final CypherCompilable _defaultValue;
  final Variable _variable;
  final CypherCompilable _listExpr;
  final CypherCompilable _mapExpr;

  _ReduceFunction(this._accVariable, this._defaultValue, this._variable,
      this._listExpr, this._mapExpr)
      : super('reduce');

  @override
  String getCypher(CypherEnvironment env) {
    final accStr =
        '${_accVariable.getCypher(env)} = ${_defaultValue.getCypher(env)}';
    final varStr = _variable.getCypher(env);
    final listStr = _listExpr.getCypher(env);
    final mapStr = _mapExpr.getCypher(env);
    return 'reduce($accStr, $varStr IN $listStr | $mapStr)';
  }
}
