# cypher_builder

A Dart library for programmatically building [Neo4j Cypher](https://neo4j.com/docs/cypher-manual/current/) queries with a fluent, type-safe API.

Inspired by the TypeScript [`@neo4j/cypher-builder`](https://github.com/neo4j/cypher-builder) library, rewritten idiomatically for Dart.

## Features

- Fluent builder API for constructing Cypher queries
- Safe parameterization — values are always passed separately, never interpolated into the query string
- Automatic variable/parameter naming with deduplication
- Full pattern support: nodes, relationships, direction, variable-length paths
- Boolean, comparison, and math operators
- WHERE, RETURN, WITH, MATCH, CREATE, MERGE, UNWIND clauses
- String escaping utilities (labels, types, properties, variables, literals)

## Usage

```dart
import 'package:cypher_builder/cypher_builder.dart';

void main() {
  final movie = NodeRef();
  final person = NodeRef();
  final rel = RelationshipRef();

  final pattern = Pattern(node: movie, options: const NodePatternOptions(labels: ['Movie']))
      .related(
        rel: rel,
        options: const RelationshipPatternOptions(type: 'ACTED_IN'),
      )
      .to(node: person, options: const NodePatternOptions(labels: ['Person']));

  final nameParam = Param('Keanu Reeves');

  final query = MatchClause([pattern])
      .where(eq(person.property('name'), nameParam))
      .returnClause([movie.property('title')]);

  final result = query.build();
  print(result.cypher);
  // MATCH (this0:Movie)-[this1:ACTED_IN]->(this2:Person)
  // WHERE this2.name = $param0
  // RETURN this0.title

  print(result.params);
  // {param0: Keanu Reeves}
}
```

## API

### References

| Class | Description |
|-------|-------------|
| `Variable` | Anonymous variable |
| `NamedVariable(name)` | Variable with explicit name |
| `NodeRef` | Node variable (prefix: `this`) |
| `NamedNode(name)` | Named node variable |
| `RelationshipRef` | Relationship variable |
| `NamedRelationship(name)` | Named relationship variable |
| `Param(value)` | Query parameter |
| `NamedParam(name, value)` | Named query parameter |
| `Literal(value)` | Literal value (string/num/bool/null/list) |

### Patterns

```dart
// Node pattern
Pattern(node: nodeRef, options: NodePatternOptions(labels: ['Movie']))

// Relationship chain
Pattern(node: a)
  .related(rel: r, options: RelationshipPatternOptions(type: 'ACTED_IN'))
  .to(node: b)
```

### Operators

```dart
// Comparison
eq(a, b)   neq(a, b)   gt(a, b)   gte(a, b)   lt(a, b)   lte(a, b)
inOp(a, b)   cypherContains(a, b)   cypherStartsWith(a, b)   cypherEndsWith(a, b)
cypherMatches(a, b)   cypherIsNull(a)   cypherIsNotNull(a)

// Boolean
and([p1, p2])   or([p1, p2])   xor([p1, p2])   not(p)

// Math
plus(a, b)   minus(a, b)   multiply(a, b)   divide(a, b)   mod(a, b)   pow(a, b)
```

### Clauses

```dart
MatchClause([pattern])
  .where(predicate)
  .returnClause([columns])

CreateClause(pattern).returnClause([columns])

MergeClause(pattern)
  .onCreateSet([[prop, value]])
  .onMatchSet([[prop, value]])

WithClause([variables]).where(predicate).match([patterns])

UnwindClause(listExpr, variable).returnClause([columns])
```

## Status

Phase 1 complete. Covers core architecture, references, patterns, comparison/boolean/math operators, and 5 main clauses. See roadmap for upcoming additions (list/map expressions, 60+ Cypher functions, additional clauses).
