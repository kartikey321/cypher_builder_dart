import '../../cypher_ast_node.dart';
import '../../cypher_compilable.dart';
import '../../environment.dart';
import '../../references/variable.dart';

class ListComprehension extends CypherASTNode {
  final Variable _variable;
  CypherCompilable? _listExpr;
  CypherCompilable? _mapExpr;
  CypherCompilable? _whereExpr;

  ListComprehension(this._variable);

  ListComprehension inList(CypherCompilable listExpr) {
    _listExpr = listExpr;
    return this;
  }

  ListComprehension where(CypherCompilable predicate) {
    _whereExpr = predicate;
    return this;
  }

  ListComprehension map(CypherCompilable mapExpr) {
    _mapExpr = mapExpr;
    return this;
  }

  @override
  String getCypher(CypherEnvironment env) {
    if (_listExpr == null) {
      throw StateError('ListComprehension needs a source list via .inList()');
    }
    final varStr = _variable.getCypher(env);
    final listStr = _listExpr!.getCypher(env);
    final whereStr = _whereExpr != null ? ' WHERE ${_whereExpr!.getCypher(env)}' : '';
    final mapStr = _mapExpr != null ? ' | ${_mapExpr!.getCypher(env)}' : '';
    return '[$varStr IN $listStr$whereStr$mapStr]';
  }
}
