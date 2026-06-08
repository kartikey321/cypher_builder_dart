import '../../cypher_compilable.dart';
import 'cypher_function.dart';

CypherAggregationFunction count(Object expr) =>
    CypherAggregationFunction('count', [expr]);

CypherAggregationFunction min(CypherCompilable expr) =>
    CypherAggregationFunction('min', [expr]);

CypherAggregationFunction max(CypherCompilable expr) =>
    CypherAggregationFunction('max', [expr]);

CypherAggregationFunction avg(CypherCompilable expr) =>
    CypherAggregationFunction('avg', [expr]);

CypherAggregationFunction sum(CypherCompilable expr) =>
    CypherAggregationFunction('sum', [expr]);

CypherAggregationFunction collect(CypherCompilable expr) =>
    CypherAggregationFunction('collect', [expr]);

CypherAggregationFunction percentileCont(
        CypherCompilable expr, CypherCompilable percentile) =>
    CypherAggregationFunction('percentileCont', [expr, percentile]);

CypherAggregationFunction percentileDisc(
        CypherCompilable expr, CypherCompilable percentile) =>
    CypherAggregationFunction('percentileDisc', [expr, percentile]);

CypherAggregationFunction stDev(CypherCompilable expr) =>
    CypherAggregationFunction('stDev', [expr]);

CypherAggregationFunction stDevP(CypherCompilable expr) =>
    CypherAggregationFunction('stDevP', [expr]);
