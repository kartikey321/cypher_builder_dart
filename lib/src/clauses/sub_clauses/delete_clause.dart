import '../../cypher_ast_node.dart';
import '../../cypher_compilable.dart';
import '../../environment.dart';

class DeleteClause extends CypherASTNode {
  final List<CypherCompilable> _items;
  final bool detach;

  DeleteClause(this._items, {this.detach = false});

  @override
  String getCypher(CypherEnvironment env) {
    if (_items.isEmpty) return '';
    final keyword = detach ? 'DETACH DELETE' : 'DELETE';
    return '$keyword ${_items.map((i) => i.getCypher(env)).join(', ')}';
  }
}
