import '../../cypher_ast_node.dart';
import '../../cypher_compilable.dart';
import '../../environment.dart';

class MathOp extends CypherASTNode {
  final String operator;
  final CypherCompilable left;
  final CypherCompilable right;

  MathOp(this.operator, this.left, this.right) {
    addChildren([left, right]);
  }

  @override
  String getCypher(CypherEnvironment env) {
    return '${left.getCypher(env)} $operator ${right.getCypher(env)}';
  }
}

MathOp plus(CypherCompilable left, CypherCompilable right) =>
    MathOp('+', left, right);

MathOp minus(CypherCompilable left, CypherCompilable right) =>
    MathOp('-', left, right);

MathOp multiply(CypherCompilable left, CypherCompilable right) =>
    MathOp('*', left, right);

MathOp divide(CypherCompilable left, CypherCompilable right) =>
    MathOp('/', left, right);

MathOp mod(CypherCompilable left, CypherCompilable right) =>
    MathOp('%', left, right);

MathOp pow(CypherCompilable left, CypherCompilable right) =>
    MathOp('^', left, right);
