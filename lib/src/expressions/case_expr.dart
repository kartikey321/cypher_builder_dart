import '../cypher_ast_node.dart';
import '../cypher_compilable.dart';
import '../environment.dart';

class CaseExpr extends CypherASTNode {
  final CypherCompilable? _comparator;
  final List<WhenClause> _whenClauses = [];
  CypherCompilable? _default;

  CaseExpr([this._comparator]);

  WhenClause when(CypherCompilable expr) {
    final clause = WhenClause(this, expr);
    _whenClauses.add(clause);
    return clause;
  }

  CaseExpr orElse(CypherCompilable defaultExpr) {
    _default = defaultExpr;
    return this;
  }

  @override
  String getCypher(CypherEnvironment env) {
    final comparatorStr =
        _comparator != null ? ' ${_comparator!.getCypher(env)}' : '';
    final whenStr = _whenClauses.map((c) => c.getCypher(env)).join('\n');
    final defaultStr =
        _default != null ? '\nELSE ${_default!.getCypher(env)}' : '';
    return 'CASE$comparatorStr\n$whenStr$defaultStr\nEND';
  }
}

class WhenClause extends CypherASTNode {
  final CaseExpr _parent;
  final CypherCompilable _predicate;
  CypherCompilable? _result;

  WhenClause(this._parent, this._predicate);

  CaseExpr then(CypherCompilable result) {
    _result = result;
    return _parent;
  }

  @override
  String getCypher(CypherEnvironment env) {
    if (_result == null) throw StateError('WHEN clause missing THEN');
    return 'WHEN ${_predicate.getCypher(env)} THEN ${_result!.getCypher(env)}';
  }
}
