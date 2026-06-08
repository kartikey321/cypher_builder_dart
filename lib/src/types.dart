import 'environment.dart';

export 'environment.dart' show BuildConfig, UnsafeEscapeOptions;

class CypherResult {
  final String cypher;
  final Map<String, Object?> params;

  const CypherResult({required this.cypher, required this.params});

  @override
  String toString() => 'CypherResult(cypher: $cypher, params: $params)';
}
