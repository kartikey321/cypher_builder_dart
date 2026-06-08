import '../../cypher_compilable.dart';
import '../../environment.dart';
import 'list_index.dart';
import 'list_range.dart';

class ListExpr implements CypherCompilable {
  final List<CypherCompilable> value;

  ListExpr(this.value);

  ListIndex index(int i) => ListIndex(this, i);
  ListRange range(int from, int to) => ListRange(this, from, to);

  @override
  String getCypher(CypherEnvironment env) {
    final parts = value.map((e) => e.getCypher(env)).join(', ');
    return '[$parts]';
  }
}
