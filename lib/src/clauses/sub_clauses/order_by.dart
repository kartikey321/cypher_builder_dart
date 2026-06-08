import '../../cypher_ast_node.dart';
import '../../cypher_compilable.dart';
import '../../environment.dart';

enum Order { asc, desc }

class OrderBy extends CypherASTNode {
  final List<(CypherCompilable, Order)> _exprs = [];
  CypherCompilable? _skip;
  CypherCompilable? _limit;
  bool _useOffset = false;

  void addElements(List<(CypherCompilable, Order)> elements) {
    _exprs.addAll(elements);
  }

  void skip(CypherCompilable value) {
    _skip = value;
    _useOffset = false;
  }

  void offset(CypherCompilable value) {
    _skip = value;
    _useOffset = true;
  }

  void limit(CypherCompilable value) => _limit = value;

  bool get hasOrder => _exprs.isNotEmpty;

  @override
  String getCypher(CypherEnvironment env) {
    final parts = <String>[];

    if (_exprs.isNotEmpty) {
      final exprStr = _exprs
          .map((e) => '${e.$1.getCypher(env)} ${e.$2.name.toUpperCase()}')
          .join(', ');
      parts.add('ORDER BY $exprStr');
    }

    if (_skip != null) {
      final keyword = _useOffset ? 'OFFSET' : 'SKIP';
      parts.add('$keyword ${_skip!.getCypher(env)}');
    }

    if (_limit != null) {
      parts.add('LIMIT ${_limit!.getCypher(env)}');
    }

    return parts.join('\n');
  }
}
