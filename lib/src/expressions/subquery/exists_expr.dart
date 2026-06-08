import '../../cypher_ast_node.dart';
import '../../cypher_compilable.dart';
import '../../environment.dart';

class ExistsExpr extends CypherASTNode {
  final CypherCompilable _subquery;

  ExistsExpr(this._subquery) {
    addChildren([_subquery]);
  }

  @override
  String getCypher(CypherEnvironment env) {
    final inner = _subquery.getCypher(env)
        .split('\n')
        .map((l) => '  $l')
        .join('\n');
    return 'EXISTS {\n$inner\n}';
  }
}
