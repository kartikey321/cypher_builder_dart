import 'cypher_compilable.dart';
import 'environment.dart';

abstract class CypherASTNode implements CypherCompilable {
  CypherASTNode? _parent;

  CypherASTNode getRoot() {
    return _parent?.getRoot() ?? this;
  }

  bool get isRoot => _parent == null;

  @override
  String getCypher(CypherEnvironment env);

  void addChildren(List<CypherCompilable> nodes) {
    for (final node in nodes) {
      if (node is CypherASTNode) {
        node._setParent(this);
      }
    }
  }

  void _setParent(CypherASTNode node) {
    _parent = node;
  }
}
