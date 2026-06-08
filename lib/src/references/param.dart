import '../environment.dart';
import 'variable.dart';

class Param extends Variable {
  final Object? value;

  Param(this.value) : super(prefix: 'param');

  bool get hasValue => value != null;

  bool get isNull => value == null;

  @override
  String getCypher(CypherEnvironment env) {
    if (value == null) return 'NULL';
    return '\$${env.getReferenceId(this)}';
  }
}

class NamedParam extends Param implements NamedReference {
  @override
  final String id;

  NamedParam(this.id, [Object? value]) : super(value);

  @override
  String getCypher(CypherEnvironment env) {
    env.addNamedParamReference(id, this);
    return super.getCypher(env);
  }
}
