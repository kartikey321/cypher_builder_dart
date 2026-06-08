import '../cypher_compilable.dart';
import '../environment.dart';
import '../utils/escape.dart';

class Variable implements CypherCompilable {
  String prefix;

  Variable({this.prefix = 'var'});

  PropertyRef property(String name) => PropertyRef(this, [name]);

  @override
  String getCypher(CypherEnvironment env) {
    final id = env.getReferenceId(this);
    return escapeVariable(id);
  }
}

abstract interface class NamedReference {
  String get id;
}

class NamedVariable extends Variable implements NamedReference {
  @override
  final String id;

  NamedVariable(this.id) : super(prefix: '');
}

// Forward declaration — implemented in property_ref.dart but needed here
// to avoid circular imports. Actual class lives in property_ref.dart.
class PropertyRef implements CypherCompilable {
  final Variable variable;
  final List<Object> propertyPath; // String | CypherCompilable

  PropertyRef(this.variable, this.propertyPath);

  PropertyRef property(String name) => PropertyRef(variable, [...propertyPath, name]);

  @override
  String getCypher(CypherEnvironment env) {
    final variableStr = variable.getCypher(env);
    final propStr = propertyPath.map((prop) {
      if (prop is String) {
        return '.${escapeProperty(prop)}';
      } else if (prop is CypherCompilable) {
        return '[${prop.getCypher(env)}]';
      }
      return '';
    }).join('');
    return '$variableStr$propStr';
  }
}
