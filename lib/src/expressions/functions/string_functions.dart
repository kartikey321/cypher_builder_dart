import '../../cypher_compilable.dart';
import 'cypher_function.dart';

CypherFunction left(CypherCompilable original, CypherCompilable length) =>
    CypherFunction('left', [original, length]);

CypherFunction right(CypherCompilable original, CypherCompilable length) =>
    CypherFunction('right', [original, length]);

CypherFunction toLower(CypherCompilable original) =>
    CypherFunction('toLower', [original]);

CypherFunction toUpper(CypherCompilable original) =>
    CypherFunction('toUpper', [original]);

CypherFunction lower(CypherCompilable original) =>
    CypherFunction('lower', [original]);

CypherFunction upper(CypherCompilable original) =>
    CypherFunction('upper', [original]);

CypherFunction cypherToString(CypherCompilable expr) =>
    CypherFunction('toString', [expr]);

CypherFunction toStringOrNull(CypherCompilable expr) =>
    CypherFunction('toStringOrNull', [expr]);

CypherFunction replace(
        CypherCompilable original, CypherCompilable search, CypherCompilable replaceWith) =>
    CypherFunction('replace', [original, search, replaceWith]);

CypherFunction split(CypherCompilable original, CypherCompilable delimiter) =>
    CypherFunction('split', [original, delimiter]);

CypherFunction substring(CypherCompilable original, CypherCompilable start,
    [CypherCompilable? length]) =>
    length != null
        ? CypherFunction('substring', [original, start, length])
        : CypherFunction('substring', [original, start]);

CypherFunction trim(CypherCompilable input) =>
    CypherFunction('trim', [input]);

CypherFunction ltrim(CypherCompilable input) =>
    CypherFunction('ltrim', [input]);

CypherFunction rtrim(CypherCompilable input) =>
    CypherFunction('rtrim', [input]);

CypherFunction btrim(CypherCompilable input) =>
    CypherFunction('btrim', [input]);

CypherFunction reverse(CypherCompilable input) =>
    CypherFunction('reverse', [input]);
