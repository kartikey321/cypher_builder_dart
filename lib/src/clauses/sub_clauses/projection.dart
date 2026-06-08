import '../../cypher_ast_node.dart';
import '../../cypher_compilable.dart';
import '../../environment.dart';

typedef ProjectionColumn = Object; // CypherCompilable | (CypherCompilable, String|CypherCompilable)

class Projection extends CypherASTNode {
  final List<ProjectionColumn> _columns = [];
  bool _isStar = false;

  Projection(List<Object> columns) {
    _addColumns(columns);
  }

  void addColumns(List<Object> columns) => _addColumns(columns);

  void _addColumns(List<Object> columns) {
    for (final col in columns) {
      if (col == '*') {
        _isStar = true;
      } else {
        _columns.add(col);
      }
    }
  }

  @override
  String getCypher(CypherEnvironment env) {
    final parts = _columns.map((col) => _serializeColumn(col, env)).toList();
    if (_isStar) parts.insert(0, '*');
    return parts.join(', ');
  }

  String _serializeColumn(Object col, CypherEnvironment env) {
    if (col is List && col.length == 2) {
      final expr = col[0] as CypherCompilable;
      final alias = col[1];
      final exprStr = expr.getCypher(env);
      final aliasStr = alias is CypherCompilable ? alias.getCypher(env) : '$alias';
      return '$exprStr AS $aliasStr';
    }
    if (col is CypherCompilable) return col.getCypher(env);
    return '$col';
  }
}
