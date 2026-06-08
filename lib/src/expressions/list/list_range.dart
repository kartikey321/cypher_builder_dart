import '../../cypher_compilable.dart';
import '../../environment.dart';

class ListRange implements CypherCompilable {
  final CypherCompilable value;
  final int from;
  final int to;

  ListRange(this.value, this.from, this.to);

  @override
  String getCypher(CypherEnvironment env) =>
      '${value.getCypher(env)}[$from..$to]';
}
