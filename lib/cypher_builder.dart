/// Cypher Builder — programmatic Neo4j Cypher query construction for Dart.
library cypher_builder;

// Core types
export 'src/types.dart';
export 'src/cypher_compilable.dart';
export 'src/environment.dart' show BuildConfig, UnsafeEscapeOptions, CypherEnvironment;

// References
export 'src/references/variable.dart' show Variable, NamedVariable, PropertyRef, NamedReference;
export 'src/references/node_ref.dart' show NodeRef, NamedNode;
export 'src/references/relationship_ref.dart' show RelationshipRef, NamedRelationship;
export 'src/references/param.dart' show Param, NamedParam;
export 'src/references/literal.dart' show Literal, LiteralValue, cypherNull, cypherTrue, cypherFalse;

// Patterns
export 'src/pattern/pattern.dart'
    show
        Pattern,
        NodePatternOptions,
        RelationshipPatternOptions,
        RelationshipDirection,
        RelationshipLength,
        ExactLength,
        AnyLength,
        RangeLength;
export 'src/pattern/partial_pattern.dart' show PartialPattern;

// Expressions
export 'src/expressions/has_label.dart' show HasLabel;
export 'src/expressions/operations/boolean_op.dart' show BooleanOp, and, or, xor, not;
export 'src/expressions/operations/comparison_op.dart'
    show
        ComparisonOp,
        eq,
        neq,
        gt,
        gte,
        lt,
        lte,
        cypherIsNull,
        cypherIsNotNull,
        inOp,
        cypherContains,
        cypherStartsWith,
        cypherEndsWith,
        cypherMatches;
export 'src/expressions/operations/math_op.dart'
    show MathOp, plus, minus, multiply, divide, mod, pow;

// Clauses
export 'src/clauses/clause.dart' show Clause;
export 'src/clauses/match_clause.dart' show MatchClause, OptionalMatch;
export 'src/clauses/return_clause.dart' show ReturnClause;
export 'src/clauses/with_clause.dart' show WithClause;
export 'src/clauses/create_clause.dart' show CreateClause;
export 'src/clauses/merge_clause.dart' show MergeClause;
export 'src/clauses/unwind_clause.dart' show UnwindClause;

// Utilities
export 'src/utils/escape.dart'
    show escapeLabel, escapeType, escapeProperty, escapeVariable, escapeLiteral;
