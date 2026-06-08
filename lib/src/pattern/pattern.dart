import '../cypher_compilable.dart';
import '../environment.dart';
import '../references/variable.dart';
import '../utils/escape.dart';
import 'partial_pattern.dart';
import 'pattern_element.dart';

class NodePatternOptions {
  final List<String>? labels;
  final Map<String, CypherCompilable>? properties;

  const NodePatternOptions({this.labels, this.properties});
}

class Pattern extends PatternElement {
  final List<String>? _labels;
  final Map<String, CypherCompilable>? _properties;
  PartialPattern? _previous;
  CypherCompilable? _whereClause;

  Pattern({
    Variable? node,
    NodePatternOptions? options,
  })  : _labels = options?.labels,
        _properties = options?.properties,
        super(node);

  Pattern._nested(
    Variable? node,
    NodePatternOptions? options,
    PartialPattern previous,
  )   : _labels = options?.labels,
        _properties = options?.properties,
        _previous = previous,
        super(node);

  PartialPattern related({
    Variable? rel,
    RelationshipPatternOptions? options,
  }) {
    return PartialPattern(
      variable: rel,
      options: options ?? const RelationshipPatternOptions(),
      previous: this,
    );
  }

  Pattern where(CypherCompilable predicate) {
    _whereClause = predicate;
    return this;
  }

  @override
  String getCypher(CypherEnvironment env) {
    final prevStr = _previous?.getCypher(env) ?? '';
    final nodeRefId = variable?.getCypher(env) ?? '';
    final labelsStr = _labels != null
        ? _labels!.map((l) => ':${escapeLabel(l)}').join('')
        : '';
    final propsStr = _properties != null ? serializeProperties(_properties!, env) : '';
    final whereStr = _whereClause != null ? ' WHERE ${_whereClause!.getCypher(env)}' : '';
    return '$prevStr($nodeRefId$labelsStr$propsStr$whereStr)';
  }
}

class RelationshipPatternOptions {
  final String? type;
  final Map<String, CypherCompilable>? properties;
  final RelationshipDirection direction;
  final RelationshipLength? length;

  const RelationshipPatternOptions({
    this.type,
    this.properties,
    this.direction = RelationshipDirection.right,
    this.length,
  });
}

enum RelationshipDirection { left, right, undirected }

sealed class RelationshipLength {}

class ExactLength extends RelationshipLength {
  final int value;
  ExactLength(this.value);
}

class AnyLength extends RelationshipLength {}

class RangeLength extends RelationshipLength {
  final int? min;
  final int? max;
  RangeLength({this.min, this.max});
}

Pattern nestedPattern(
  Variable? node,
  NodePatternOptions? options,
  PartialPattern previous,
) =>
    Pattern._nested(node, options, previous);
