import '../cypher_compilable.dart';
import '../environment.dart';
import '../references/literal.dart';
import 'clause.dart';
import 'sub_clauses/order_by.dart';
import 'sub_clauses/projection.dart';

class ReturnClause extends Clause {
  final Projection _projection;
  bool _distinct = false;
  OrderBy? _orderBy;

  ReturnClause(List<Object> columns) : _projection = Projection(columns);

  ReturnClause distinct() {
    _distinct = true;
    return this;
  }

  ReturnClause addColumns(List<Object> columns) {
    _projection.addColumns(columns);
    return this;
  }

  ReturnClause orderBy(List<(CypherCompilable, Order)> elements) {
    _orderBy ??= OrderBy();
    _orderBy!.addElements(elements);
    return this;
  }

  ReturnClause skip(int value) {
    _orderBy ??= OrderBy();
    _orderBy!.skip(Literal(value));
    return this;
  }

  ReturnClause limit(int value) {
    _orderBy ??= OrderBy();
    _orderBy!.limit(Literal(value));
    return this;
  }

  @override
  String getCypher(CypherEnvironment env) {
    final projStr = _projection.getCypher(env);
    final distinctStr = _distinct ? ' DISTINCT' : '';
    final orderStr = _orderBy != null ? '\n${_orderBy!.getCypher(env)}' : '';
    final next = compileNextClause(env);
    return 'RETURN$distinctStr $projStr$orderStr$next';
  }
}
