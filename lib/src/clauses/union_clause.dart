import '../cypher_compilable.dart';
import '../environment.dart';
import 'clause.dart';

class UnionClause extends Clause {
  final CypherCompilable _left;
  final CypherCompilable _right;
  final bool _all;

  UnionClause(this._left, this._right, {bool all = false})
      : _all = all {
    addChildren([_left, _right]);
  }

  @override
  String getCypher(CypherEnvironment env) {
    final leftStr = _left.getCypher(env);
    final rightStr = _right.getCypher(env);
    final keyword = _all ? 'UNION ALL' : 'UNION';
    return '$leftStr\n$keyword\n$rightStr';
  }
}
