import '../cypher_compilable.dart';
import '../environment.dart';
import 'clause.dart';
import 'return_clause.dart';
import 'sub_clauses/set_clause.dart';
import 'with_clause.dart';

export 'sub_clauses/set_clause.dart' show SetParam;

class MergeClause extends Clause {
  final CypherCompilable _pattern;
  final List<SetParam> _onCreateSet = [];
  final List<SetParam> _onMatchSet = [];

  MergeClause(this._pattern) {
    addChildren([_pattern]);
  }

  MergeClause onCreateSet(List<SetParam> params) {
    _onCreateSet.addAll(params);
    return this;
  }

  MergeClause onMatchSet(List<SetParam> params) {
    _onMatchSet.addAll(params);
    return this;
  }

  ReturnClause returnClause(List<Object> columns) {
    final ret = ReturnClause(columns);
    addNextClause(ret);
    return ret;
  }

  WithClause withClause(List<Object> columns) {
    final w = WithClause(columns);
    addNextClause(w);
    return w;
  }

  @override
  String getCypher(CypherEnvironment env) {
    final patternStr = _pattern.getCypher(env);
    final onCreateStr = _buildSetStr('ON CREATE SET', _onCreateSet, env);
    final onMatchStr = _buildSetStr('ON MATCH SET', _onMatchSet, env);
    final next = compileNextClause(env);
    return 'MERGE $patternStr$onCreateStr$onMatchStr$next';
  }

  String _buildSetStr(String keyword, List<SetParam> params, CypherEnvironment env) {
    if (params.isEmpty) return '';
    final parts = params
        .map((p) => '${p.$1.getCypher(env)} = ${p.$2.getCypher(env)}')
        .join(', ');
    return '\n$keyword $parts';
  }
}
