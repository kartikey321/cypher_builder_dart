import '../../cypher_compilable.dart';
import '../../environment.dart';

class ListIndex implements CypherCompilable {
  final CypherCompilable value;
  final int index;

  ListIndex(this.value, this.index);

  @override
  String getCypher(CypherEnvironment env) =>
      '${value.getCypher(env)}[$index]';
}
