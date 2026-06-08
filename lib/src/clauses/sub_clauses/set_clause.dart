import '../../cypher_ast_node.dart';
import '../../cypher_compilable.dart';
import '../../environment.dart';

typedef SetParam = (CypherCompilable, CypherCompilable);

class SetClause extends CypherASTNode {
  final List<SetParam> _params;

  SetClause(this._params);

  @override
  String getCypher(CypherEnvironment env) {
    if (_params.isEmpty) return '';
    final parts = _params.map((p) {
      return '${p.$1.getCypher(env)} = ${p.$2.getCypher(env)}';
    }).join(', ');
    return 'SET $parts';
  }
}
