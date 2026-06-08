import '../cypher_compilable.dart';
import '../environment.dart';
import 'clause.dart';
import 'sub_clauses/where_clause.dart';
import 'sub_clauses/projection.dart';
import 'return_clause.dart';
import 'with_clause.dart';

class MatchClause extends Clause {
  final List<CypherCompilable> _patterns;
  bool _optional = false;
  WhereClause? _where;

  MatchClause(List<CypherCompilable> patterns)
      : _patterns = patterns,
        assert(patterns.isNotEmpty, 'At least one pattern must be provided to Match') {
    addChildren(patterns);
  }

  MatchClause optional() {
    _optional = true;
    return this;
  }

  MatchClause where(CypherCompilable predicate) {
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
    final patternStrs = _patterns.map((p) => p.getCypher(env)).toList();
    final whereStr = _where != null ? '\n${_where!.getCypher(env)}' : '';
    final next = compileNextClause(env);
    final optStr = _optional ? 'OPTIONAL ' : '';

    final patternStr = patternStrs.length > 1
        ? patternStrs.map((p) => '\n  $p').join(',')
        : ' ${patternStrs[0]}';

    return '${optStr}MATCH$patternStr$whereStr$next';
  }
}

class OptionalMatch extends MatchClause {
  OptionalMatch(super.patterns) {
    optional();
  }
}
