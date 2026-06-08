const _reservedVarNames = {'contains', 'in', 'where', 'is'};

String escapeLabel(String label) => _escapeIfNeeded(label);

String escapeType(String type) => _escapeIfNeeded(type);

String escapeProperty(String propName) => _escapeIfNeeded(propName);

String escapeVariable(String varName) {
  if (_reservedVarNames.contains(varName.toLowerCase())) {
    return _escapeString(varName);
  }
  return _escapeIfNeeded(varName);
}

String escapeLiteral(String str) {
  final normalized = str.replaceAll('\\u0027', "'").replaceAll('\\u005C', '\\');
  final escaped = normalized.replaceAll('\\', '\\\\').replaceAll("'", "\\'");
  return "'$escaped'";
}

String _escapeIfNeeded(String str) {
  final normalized = _normalizeString(str);
  if (_needsEscape(normalized)) {
    return _escapeString(normalized);
  }
  return normalized;
}

String _escapeString(String str) {
  final normalized = _normalizeString(str);
  final escaped = normalized.replaceAll('`', '``');
  return '`$escaped`';
}

String _normalizeString(String str) => str.replaceAll('\\u0060', '`');

bool _needsEscape(String str) {
  if (str.isEmpty) return false;
  final validStr = RegExp(r'^[a-zA-Z_][0-9a-zA-Z_]*$');
  return !validStr.hasMatch(str);
}
