import '../cypher_compilable.dart';
import '../environment.dart';
import '../references/variable.dart';
import '../utils/escape.dart';
import 'pattern.dart';
import 'pattern_element.dart';

class PartialPattern extends PatternElement {
  final RelationshipPatternOptions _options;
  final Pattern _previous;
  CypherCompilable? _whereClause;

  PartialPattern({
    required Variable? variable,
    required RelationshipPatternOptions options,
    required Pattern previous,
  })  : _options = options,
        _previous = previous,
        super(variable);

  Pattern to({Variable? node, NodePatternOptions? options}) {
    return nestedPattern(node, options, this);
  }

  PartialPattern where(CypherCompilable predicate) {
    _whereClause = predicate;
    return this;
  }

  @override
  String getCypher(CypherEnvironment env) {
    final prevStr = _previous.getCypher(env);
    final relStr = variable?.getCypher(env) ?? '';
    final typeStr = _options.type != null ? ':${escapeType(_options.type!)}' : '';
    final propsStr = _options.properties != null
        ? serializeProperties(_options.properties!, env)
        : '';
    final whereStr = _whereClause != null ? ' WHERE ${_whereClause!.getCypher(env)}' : '';
    final lengthStr = _generateLengthStr();

    final leftArrow = _options.direction == RelationshipDirection.left ? '<-' : '-';
    final rightArrow = _options.direction == RelationshipDirection.right ? '->' : '-';

    return '$prevStr$leftArrow[$relStr$typeStr$lengthStr$whereStr$propsStr]$rightArrow';
  }

  String _generateLengthStr() {
    final length = _options.length;
    if (length == null) return '';
    if (length is ExactLength) return '*${length.value}';
    if (length is AnyLength) return '*';
    if (length is RangeLength) {
      final min = length.min?.toString() ?? '';
      final max = length.max?.toString() ?? '';
      return '*$min..$max';
    }
    return '';
  }
}
