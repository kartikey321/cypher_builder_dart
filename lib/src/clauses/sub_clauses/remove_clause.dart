import '../../cypher_ast_node.dart';
import '../../cypher_compilable.dart';
import '../../environment.dart';

class RemoveClause extends CypherASTNode {
  final List<CypherCompilable> _items;

  RemoveClause(this._items);

  @override
  String getCypher(CypherEnvironment env) {
    if (_items.isEmpty) return '';
    return 'REMOVE ${_items.map((i) => i.getCypher(env)).join(', ')}';
  }
}
