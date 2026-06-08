import '../cypher_ast_node.dart';
import '../environment.dart';
import '../references/variable.dart';
import '../utils/escape.dart';

class HasLabel extends CypherASTNode {
  final Variable _variable;
  final List<String> _labels;

  HasLabel(this._variable, this._labels) {
    addChildren([_variable]);
  }

  @override
  String getCypher(CypherEnvironment env) {
    final varStr = _variable.getCypher(env);
    final labelsStr = _labels.map((l) => ':${escapeLabel(l)}').join('');
    return '$varStr$labelsStr';
  }
}
