import '../environment.dart';
import 'clause.dart';
import 'sub_clauses/projection.dart';

class ReturnClause extends Clause {
  final Projection _projection;
  bool _distinct = false;

  ReturnClause(List<Object> columns) : _projection = Projection(columns);

  ReturnClause distinct() {
    _distinct = true;
    return this;
  }

  ReturnClause addColumns(List<Object> columns) {
    _projection.addColumns(columns);
    return this;
  }

  @override
  String getCypher(CypherEnvironment env) {
    final projStr = _projection.getCypher(env);
    final distinctStr = _distinct ? ' DISTINCT' : '';
    final next = compileNextClause(env);
    return 'RETURN$distinctStr $projStr$next';
  }
}
