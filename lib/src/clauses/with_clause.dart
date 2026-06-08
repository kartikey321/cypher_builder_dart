import '../cypher_compilable.dart';
import '../environment.dart';
import 'clause.dart';
import 'match_clause.dart';
import 'return_clause.dart';
import 'sub_clauses/projection.dart';
import 'sub_clauses/where_clause.dart';

class WithClause extends Clause {
  final Projection _projection;
  bool _distinct = false;
  WhereClause? _where;

  WithClause(List<Object> columns) : _projection = Projection(columns);

  WithClause distinct() {
    _distinct = true;
    return this;
  }

  WithClause where(CypherCompilable predicate) {
    if (_where != null) {
      _where!.andPredicate(predicate);
    } else {
      _where = WhereClause(predicate);
      addChildren([_where!]);
    }
    return this;
  }

  ReturnClause returnClause(List<Object> columns) {
    final ret = ReturnClause(columns);
    addNextClause(ret);
    return ret;
  }

  MatchClause match(List<CypherCompilable> patterns) {
    final m = MatchClause(patterns);
    addNextClause(m);
    return m;
  }

  WithClause withClause(List<Object> columns) {
    final w = WithClause(columns);
    addNextClause(w);
    return w;
  }

  @override
  String getCypher(CypherEnvironment env) {
    final projStr = _projection.getCypher(env);
    final distinctStr = _distinct ? ' DISTINCT' : '';
    final whereStr = _where != null ? '\n${_where!.getCypher(env)}' : '';
    final next = compileNextClause(env);
    return 'WITH$distinctStr $projStr$whereStr$next';
  }
}
