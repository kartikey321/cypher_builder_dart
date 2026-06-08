import '../cypher_compilable.dart';
import '../environment.dart';
import '../references/variable.dart';
import 'clause.dart';
import 'return_clause.dart';
import 'with_clause.dart';
import 'match_clause.dart';

class UnwindClause extends Clause {
  final CypherCompilable _expr;
  final Variable _variable;

  UnwindClause(this._expr, this._variable) {
    addChildren([_expr, _variable]);
  }

  ReturnClause returnClause(List<Object> columns) {
    final ret = ReturnClause(columns);
    addNextClause(ret);
    return ret;
  }

  WithClause withClause(List<Object> columns) {
    final w = WithClause(columns);
    addNextClause(w);
    return w;
  }

  MatchClause match(List<CypherCompilable> patterns) {
    final m = MatchClause(patterns);
    addNextClause(m);
    return m;
  }

  @override
  String getCypher(CypherEnvironment env) {
    final exprStr = _expr.getCypher(env);
    final varStr = _variable.getCypher(env);
    final next = compileNextClause(env);
    return 'UNWIND $exprStr AS $varStr$next';
  }
}
