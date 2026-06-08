import '../cypher_compilable.dart';
import '../environment.dart';
import '../references/literal.dart';
import 'clause.dart';
import 'create_clause.dart';
import 'merge_clause.dart';
import 'return_clause.dart';
import 'sub_clauses/delete_clause.dart';
import 'sub_clauses/order_by.dart';
import 'sub_clauses/remove_clause.dart';
import 'sub_clauses/set_clause.dart';
import 'sub_clauses/where_clause.dart';
import 'unwind_clause.dart';
import 'with_clause.dart';

class MatchClause extends Clause {
  final List<CypherCompilable> _patterns;
  bool _optional = false;
  WhereClause? _where;
  SetClause? _set;
  RemoveClause? _remove;
  DeleteClause? _delete;
  OrderBy? _orderBy;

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

  MatchClause set(List<SetParam> params) {
    _set = SetClause(params);
    return this;
  }

  MatchClause remove(List<CypherCompilable> items) {
    _remove = RemoveClause(items);
    return this;
  }

  MatchClause delete(List<CypherCompilable> items, {bool detach = false}) {
    _delete = DeleteClause(items, detach: detach);
    return this;
  }

  MatchClause orderBy(List<(CypherCompilable, Order)> elements) {
    _orderBy ??= OrderBy();
    _orderBy!.addElements(elements);
    return this;
  }

  MatchClause skip(int value) {
    _orderBy ??= OrderBy();
    _orderBy!.skip(Literal(value));
    return this;
  }

  MatchClause limit(int value) {
    _orderBy ??= OrderBy();
    _orderBy!.limit(Literal(value));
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

  CreateClause create(CypherCompilable pattern) {
    final c = CreateClause(pattern);
    addNextClause(c);
    return c;
  }

  MergeClause merge(CypherCompilable pattern) {
    final m = MergeClause(pattern);
    addNextClause(m);
    return m;
  }

  @override
  String getCypher(CypherEnvironment env) {
    final patternStrs = _patterns.map((p) => p.getCypher(env)).toList();
    final whereStr = _where != null ? '\n${_where!.getCypher(env)}' : '';
    final setStr = _set != null ? '\n${_set!.getCypher(env)}' : '';
    final removeStr = _remove != null ? '\n${_remove!.getCypher(env)}' : '';
    final deleteStr = _delete != null ? '\n${_delete!.getCypher(env)}' : '';
    final orderStr = _orderBy != null ? '\n${_orderBy!.getCypher(env)}' : '';
    final next = compileNextClause(env);
    final optStr = _optional ? 'OPTIONAL ' : '';

    final patternStr = patternStrs.length > 1
        ? patternStrs.map((p) => '\n  $p').join(',')
        : ' ${patternStrs[0]}';

    return '${optStr}MATCH$patternStr$whereStr$setStr$removeStr$deleteStr$orderStr$next';
  }
}

class OptionalMatch extends MatchClause {
  OptionalMatch(super.patterns) {
    optional();
  }
}
