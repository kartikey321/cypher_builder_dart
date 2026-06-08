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

// Expressions — operations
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
export 'src/expressions/concat_op.dart' show ConcatOp, concat;

// Expressions — collections
export 'src/expressions/list/list_expr.dart' show ListExpr;
export 'src/expressions/list/list_index.dart' show ListIndex;
export 'src/expressions/list/list_range.dart' show ListRange;
export 'src/expressions/list/list_comprehension.dart' show ListComprehension;
export 'src/expressions/map/map_expr.dart' show MapExpr;
export 'src/expressions/map/map_projection.dart' show MapProjection;
export 'src/expressions/case_expr.dart' show CaseExpr, WhenClause;

// Expressions — subquery
export 'src/expressions/subquery/exists_expr.dart' show ExistsExpr;

// Functions
export 'src/expressions/functions/cypher_function.dart'
    show CypherFunction, CypherAggregationFunction;
export 'src/expressions/functions/aggregation.dart'
    show count, min, max, avg, sum, collect, percentileCont, percentileDisc, stDev, stDevP;
export 'src/expressions/functions/string_functions.dart'
    show
        left,
        right,
        toLower,
        toUpper,
        lower,
        upper,
        cypherToString,
        toStringOrNull,
        replace,
        split,
        substring,
        trim,
        ltrim,
        rtrim,
        btrim,
        reverse;
export 'src/expressions/functions/math_functions.dart'
    show
        abs,
        ceil,
        floor,
        sign,
        sqrt,
        rand,
        e,
        pi,
        exp,
        log,
        log10,
        sin,
        cos,
        tan,
        asin,
        acos,
        atan,
        atan2,
        cot,
        degrees,
        radians,
        haversin,
        cosh,
        sinh,
        tanh,
        coth,
        round;
export 'src/expressions/functions/scalar_functions.dart'
    show
        coalesce,
        elementId,
        endNode,
        startNode,
        head,
        last,
        cypherLength,
        properties,
        randomUUID,
        size,
        timestamp,
        toBoolean,
        toBooleanOrNull,
        toFloat,
        toFloatOrNull,
        toInteger,
        toIntegerOrNull,
        cypherType,
        valueType,
        nullIf,
        charLength,
        characterLength;
export 'src/expressions/functions/list_functions.dart'
    show keys, labels, nodes, relationships, tail, toBooleanList, toFloatList, toIntegerList, toStringList, range, reduce;
export 'src/expressions/functions/predicate_functions.dart'
    show PredicateFunction, existsPattern, cypherIsEmpty, all, any, none, single;

// Clauses
export 'src/clauses/clause.dart' show Clause;
export 'src/clauses/match_clause.dart' show MatchClause, OptionalMatch;
export 'src/clauses/return_clause.dart' show ReturnClause;
export 'src/clauses/with_clause.dart' show WithClause;
export 'src/clauses/create_clause.dart' show CreateClause;
export 'src/clauses/merge_clause.dart' show MergeClause;
export 'src/clauses/unwind_clause.dart' show UnwindClause;
export 'src/clauses/union_clause.dart' show UnionClause;
export 'src/clauses/sub_clauses/order_by.dart' show OrderBy, Order;
export 'src/clauses/sub_clauses/set_clause.dart' show SetClause, SetParam;
export 'src/clauses/sub_clauses/remove_clause.dart' show RemoveClause;
export 'src/clauses/sub_clauses/delete_clause.dart' show DeleteClause;

// Utilities
export 'src/utils/escape.dart'
    show escapeLabel, escapeType, escapeProperty, escapeVariable, escapeLiteral;
