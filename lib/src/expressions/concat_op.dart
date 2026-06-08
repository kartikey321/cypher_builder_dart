import '../cypher_ast_node.dart';
import '../cypher_compilable.dart';
import '../environment.dart';

class ConcatOp extends CypherASTNode {
  final CypherCompilable left;
  final CypherCompilable right;

  ConcatOp(this.left, this.right) {
    addChildren([left, right]);
  }

  @override
  String getCypher(CypherEnvironment env) =>
      '${left.getCypher(env)} + ${right.getCypher(env)}';
}

ConcatOp concat(CypherCompilable left, CypherCompilable right) =>
    ConcatOp(left, right);
