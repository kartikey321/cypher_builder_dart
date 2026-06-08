import '../cypher_ast_node.dart';
import '../environment.dart';
import '../types.dart';

abstract class Clause extends CypherASTNode {
  Clause? _nextClause;

  CypherResult build({BuildConfig? config}) {
    final cfg = config ?? const BuildConfig();
    if (isRoot) {
      final env = CypherEnvironment(prefix: cfg.prefix, config: cfg);
      final cypher = getCypher(env);
      if (cfg.extraParams != null) {
        final extra = cfg.extraParams!.map((k, v) => MapEntry(k, v));
        // wrap raw values as params if needed — for now pass through
        env.addExtraParams({});
      }
      return CypherResult(
        cypher: _prependVersion(cypher, cfg.cypherVersion),
        params: env.getParams(),
      );
    }
    final root = getRoot();
    if (root is Clause) return root.build(config: config);
    throw StateError('Cannot build root: ${root.runtimeType}');
  }

  String _prependVersion(String cypher, String? version) {
    if (version == null) return cypher;
    return 'CYPHER $version\n$cypher';
  }

  void addNextClause(Clause clause) {
    if (_nextClause != null) {
      throw StateError('Cannot add ${clause.runtimeType} because this clause already has a next clause');
    }
    _nextClause = clause;
    addChildren([clause]);
  }

  String compileNextClause(CypherEnvironment env) {
    if (_nextClause == null) return '';
    return '\n${_nextClause!.getCypher(env)}';
  }
}
