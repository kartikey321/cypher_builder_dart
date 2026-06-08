import '../../cypher_compilable.dart';
import '../../environment.dart';
import '../../pattern/pattern.dart';
import '../../references/variable.dart';
import 'cypher_function.dart';

class PredicateFunction extends CypherFunction {
  PredicateFunction(super.name, [super.params]);
}

PredicateFunction existsPattern(Pattern pattern) =>
    _ExistsPatternFunction(pattern);

PredicateFunction cypherIsEmpty(CypherCompilable list) =>
    PredicateFunction('isEmpty', [list]);

PredicateFunction all(
        Variable variable, CypherCompilable listExpr, CypherCompilable where) =>
    _ListPredicateFunction('all', variable, listExpr, where);

PredicateFunction any(
        Variable variable, CypherCompilable listExpr, CypherCompilable where) =>
    _ListPredicateFunction('any', variable, listExpr, where);

PredicateFunction none(
        Variable variable, CypherCompilable listExpr, CypherCompilable where) =>
    _ListPredicateFunction('none', variable, listExpr, where);

PredicateFunction single(
        Variable variable, CypherCompilable listExpr, CypherCompilable where) =>
    _ListPredicateFunction('single', variable, listExpr, where);

class _ExistsPatternFunction extends PredicateFunction {
  final Pattern _pattern;

  _ExistsPatternFunction(this._pattern) : super('exists');

  @override
  String getCypher(CypherEnvironment env) =>
      'exists(${_pattern.getCypher(env)})';
}

class _ListPredicateFunction extends PredicateFunction {
  final Variable _variable;
  final CypherCompilable _listExpr;
  final CypherCompilable _whereFilter;

  _ListPredicateFunction(
    String name,
    this._variable,
    this._listExpr,
    this._whereFilter,
  ) : super(name, const []);

  @override
  String getCypher(CypherEnvironment env) {
    final varStr = _variable.getCypher(env);
    final listStr = _listExpr.getCypher(env);
    final whereStr = _whereFilter.getCypher(env);
    return '$name($varStr IN $listStr WHERE $whereStr)';
  }
}
