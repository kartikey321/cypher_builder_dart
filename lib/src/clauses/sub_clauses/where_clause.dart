import '../../cypher_ast_node.dart';
import '../../cypher_compilable.dart';
import '../../environment.dart';
import '../../expressions/operations/boolean_op.dart';

class WhereClause extends CypherASTNode {
  CypherCompilable _predicate;

  WhereClause(this._predicate) {
    addChildren([_predicate]);
  }

  void andPredicate(CypherCompilable op) {
    final combined = and([_predicate, op]) ?? op;
    _predicate = combined;
    addChildren([_predicate]);
  }

  @override
  String getCypher(CypherEnvironment env) {
    final opStr = _predicate.getCypher(env);
    if (opStr.isEmpty) return '';
    return 'WHERE $opStr';
  }
}
