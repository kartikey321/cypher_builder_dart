import '../../cypher_ast_node.dart';
import '../../cypher_compilable.dart';
import '../../environment.dart';

class ComparisonOp extends CypherASTNode {
  final String operator;
  final CypherCompilable leftExpr;
  final CypherCompilable? rightExpr;

  ComparisonOp(this.operator, this.leftExpr, [this.rightExpr]) {
    addChildren([leftExpr, if (rightExpr != null) rightExpr!]);
  }

  @override
  String getCypher(CypherEnvironment env) {
    final left = '${leftExpr.getCypher(env)} ';
    final right = rightExpr != null ? ' ${rightExpr!.getCypher(env)}' : '';
    return '$left$operator$right';
  }
}

ComparisonOp eq(CypherCompilable left, CypherCompilable right) =>
    ComparisonOp('=', left, right);

ComparisonOp neq(CypherCompilable left, CypherCompilable right) =>
    ComparisonOp('<>', left, right);

ComparisonOp gt(CypherCompilable left, CypherCompilable right) =>
    ComparisonOp('>', left, right);

ComparisonOp gte(CypherCompilable left, CypherCompilable right) =>
    ComparisonOp('>=', left, right);

ComparisonOp lt(CypherCompilable left, CypherCompilable right) =>
    ComparisonOp('<', left, right);

ComparisonOp lte(CypherCompilable left, CypherCompilable right) =>
    ComparisonOp('<=', left, right);

ComparisonOp cypherIsNull(CypherCompilable expr) =>
    ComparisonOp('IS NULL', expr);

ComparisonOp cypherIsNotNull(CypherCompilable expr) =>
    ComparisonOp('IS NOT NULL', expr);

ComparisonOp inOp(CypherCompilable left, CypherCompilable right) =>
    ComparisonOp('IN', left, right);

ComparisonOp cypherContains(CypherCompilable left, CypherCompilable right) =>
    ComparisonOp('CONTAINS', left, right);

ComparisonOp cypherStartsWith(CypherCompilable left, CypherCompilable right) =>
    ComparisonOp('STARTS WITH', left, right);

ComparisonOp cypherEndsWith(CypherCompilable left, CypherCompilable right) =>
    ComparisonOp('ENDS WITH', left, right);

ComparisonOp cypherMatches(CypherCompilable left, CypherCompilable right) =>
    ComparisonOp('=~', left, right);
