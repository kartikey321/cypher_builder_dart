import '../../cypher_ast_node.dart';
import '../../cypher_compilable.dart';
import '../../environment.dart';

abstract class BooleanOp extends CypherASTNode {
  final String operator;
  BooleanOp(this.operator);
}

class _BinaryOp extends BooleanOp {
  final List<CypherCompilable> children;

  _BinaryOp(super.operator, this.children) {
    addChildren(children);
  }

  @override
  String getCypher(CypherEnvironment env) {
    final parts = children.map((c) => c.getCypher(env)).where((s) => s.isNotEmpty).toList();
    if (parts.length <= 1) {
      throw StateError('Boolean operation $operator does not have enough predicates');
    }
    return '(${parts.join(' $operator ')})';
  }
}

class _NotOp extends BooleanOp {
  final CypherCompilable child;

  _NotOp(this.child) : super('NOT') {
    addChildren([child]);
  }

  @override
  String getCypher(CypherEnvironment env) {
    final childStr = child.getCypher(env);
    if (child is _BinaryOp) return 'NOT $childStr';
    return 'NOT ($childStr)';
  }
}

/// Returns an AND combination of predicates, or the single predicate if only one, or null if empty.
CypherCompilable? and(List<CypherCompilable?> ops) {
  final filtered = ops.whereType<CypherCompilable>().toList();
  if (filtered.length >= 2) return _BinaryOp('AND', filtered);
  return filtered.isNotEmpty ? filtered.first : null;
}

/// Returns an OR combination of predicates, or the single predicate if only one, or null if empty.
CypherCompilable? or(List<CypherCompilable?> ops) {
  final filtered = ops.whereType<CypherCompilable>().toList();
  if (filtered.length >= 2) return _BinaryOp('OR', filtered);
  return filtered.isNotEmpty ? filtered.first : null;
}

/// Returns an XOR combination of predicates, or the single predicate if only one, or null if empty.
CypherCompilable? xor(List<CypherCompilable?> ops) {
  final filtered = ops.whereType<CypherCompilable>().toList();
  if (filtered.length >= 2) return _BinaryOp('XOR', filtered);
  return filtered.isNotEmpty ? filtered.first : null;
}

BooleanOp not(CypherCompilable child) => _NotOp(child);
