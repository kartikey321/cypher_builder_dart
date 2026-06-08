import '../../cypher_compilable.dart';
import 'cypher_function.dart';

CypherFunction coalesce(CypherCompilable expr, [List<CypherCompilable> rest = const []]) =>
    CypherFunction('coalesce', [expr, ...rest]);

CypherFunction elementId(CypherCompilable variable) =>
    CypherFunction('elementId', [variable]);

CypherFunction endNode(CypherCompilable relationship) =>
    CypherFunction('endNode', [relationship]);

CypherFunction startNode(CypherCompilable relationship) =>
    CypherFunction('startNode', [relationship]);

CypherFunction head(CypherCompilable expr) => CypherFunction('head', [expr]);
CypherFunction last(CypherCompilable expr) => CypherFunction('last', [expr]);
CypherFunction cypherLength(CypherCompilable path) => CypherFunction('length', [path]);
CypherFunction properties(CypherCompilable expr) => CypherFunction('properties', [expr]);
CypherFunction randomUUID() => CypherFunction('randomUUID');
CypherFunction size(CypherCompilable expr) => CypherFunction('size', [expr]);
CypherFunction timestamp() => CypherFunction('timestamp');
CypherFunction toBoolean(CypherCompilable expr) => CypherFunction('toBoolean', [expr]);
CypherFunction toBooleanOrNull(CypherCompilable expr) => CypherFunction('toBooleanOrNull', [expr]);
CypherFunction toFloat(CypherCompilable expr) => CypherFunction('toFloat', [expr]);
CypherFunction toFloatOrNull(CypherCompilable expr) => CypherFunction('toFloatOrNull', [expr]);
CypherFunction toInteger(CypherCompilable expr) => CypherFunction('toInteger', [expr]);
CypherFunction toIntegerOrNull(CypherCompilable expr) => CypherFunction('toIntegerOrNull', [expr]);
CypherFunction cypherType(CypherCompilable relationship) => CypherFunction('type', [relationship]);
CypherFunction valueType(CypherCompilable expr) => CypherFunction('valueType', [expr]);
CypherFunction nullIf(CypherCompilable expr1, CypherCompilable expr2) =>
    CypherFunction('nullIf', [expr1, expr2]);
CypherFunction charLength(CypherCompilable expr) => CypherFunction('char_length', [expr]);
CypherFunction characterLength(CypherCompilable expr) => CypherFunction('character_length', [expr]);
