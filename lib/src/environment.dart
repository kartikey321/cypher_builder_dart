import 'references/variable.dart';
import 'references/param.dart';

class BuildConfig {
  final String? cypherVersion;
  final String? prefix;
  final Map<String, Object?>? extraParams;
  final UnsafeEscapeOptions unsafeEscapeOptions;

  const BuildConfig({
    this.cypherVersion,
    this.prefix,
    this.extraParams,
    this.unsafeEscapeOptions = const UnsafeEscapeOptions(),
  });
}

class UnsafeEscapeOptions {
  final bool disableNodeLabelEscaping;
  final bool disableRelationshipTypeEscaping;

  const UnsafeEscapeOptions({
    this.disableNodeLabelEscaping = false,
    this.disableRelationshipTypeEscaping = false,
  });
}

class CypherEnvironment {
  final String _globalPrefix;
  final Map<Variable, String> _references = {};
  final List<Param> _params = [];
  final BuildConfig config;

  CypherEnvironment({String? prefix, BuildConfig? config})
      : _globalPrefix = prefix ?? '',
        config = config ?? const BuildConfig();

  String getReferenceId(Variable reference) {
    if (reference is NamedReference) return (reference as NamedReference).id;
    final id = _references[reference];
    if (id == null) {
      return _addVariableReference(reference);
    }
    return id;
  }

  Map<String, Object?> getParams() {
    final result = <String, Object?>{};
    for (final param in _params) {
      final key = getReferenceId(param);
      if (param.hasValue) {
        result[key] = param.value;
      }
    }
    return result;
  }

  void addExtraParams(Map<String, Param> params) {
    for (final entry in params.entries) {
      addNamedParamReference(entry.key, entry.value);
    }
  }

  void addNamedParamReference(String name, Param param) {
    if (!_references.containsKey(param)) {
      _addParam(name, param);
    }
  }

  int getParamsSize() => _params.length;

  String _addParam(String id, Param param) {
    _references[param] = id;
    _params.add(param);
    return id;
  }

  String _addVariableReference(Variable variable) {
    final paramIndex = getParamsSize();

    if (variable is Param) {
      final varId = '$_globalPrefix${variable.prefix}$paramIndex';
      return _addParam(varId, variable);
    }

    final varIndex = _references.length - paramIndex;
    final varId = '$_globalPrefix${variable.prefix}$varIndex';
    _references[variable] = varId;
    return varId;
  }
}
