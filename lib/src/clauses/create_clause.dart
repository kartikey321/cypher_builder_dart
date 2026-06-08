import '../cypher_compilable.dart';
import '../environment.dart';
import 'clause.dart';
import 'return_clause.dart';
import 'with_clause.dart';

class CreateClause extends Clause {
  final CypherCompilable _pattern;

  CreateClause(this._pattern) {
    addChildren([_pattern]);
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

  @override
  String getCypher(CypherEnvironment env) {
    final patternStr = _pattern.getCypher(env);
    final next = compileNextClause(env);
    return 'CREATE $patternStr$next';
  }
}
