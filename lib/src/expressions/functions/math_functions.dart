import '../../cypher_compilable.dart';
import 'cypher_function.dart';

CypherFunction abs(CypherCompilable expr) => CypherFunction('abs', [expr]);
CypherFunction ceil(CypherCompilable expr) => CypherFunction('ceil', [expr]);
CypherFunction floor(CypherCompilable expr) => CypherFunction('floor', [expr]);
CypherFunction sign(CypherCompilable expr) => CypherFunction('sign', [expr]);
CypherFunction sqrt(CypherCompilable expr) => CypherFunction('sqrt', [expr]);
CypherFunction rand() => CypherFunction('rand');
CypherFunction e() => CypherFunction('e');
CypherFunction pi() => CypherFunction('pi');
CypherFunction exp(CypherCompilable expr) => CypherFunction('exp', [expr]);
CypherFunction log(CypherCompilable expr) => CypherFunction('log', [expr]);
CypherFunction log10(CypherCompilable expr) => CypherFunction('log10', [expr]);
CypherFunction sin(CypherCompilable expr) => CypherFunction('sin', [expr]);
CypherFunction cos(CypherCompilable expr) => CypherFunction('cos', [expr]);
CypherFunction tan(CypherCompilable expr) => CypherFunction('tan', [expr]);
CypherFunction asin(CypherCompilable expr) => CypherFunction('asin', [expr]);
CypherFunction acos(CypherCompilable expr) => CypherFunction('acos', [expr]);
CypherFunction atan(CypherCompilable expr) => CypherFunction('atan', [expr]);
CypherFunction atan2(CypherCompilable expr) => CypherFunction('atan2', [expr]);
CypherFunction cot(CypherCompilable expr) => CypherFunction('cot', [expr]);
CypherFunction degrees(CypherCompilable expr) => CypherFunction('degrees', [expr]);
CypherFunction radians(CypherCompilable expr) => CypherFunction('radians', [expr]);
CypherFunction haversin(CypherCompilable expr) => CypherFunction('haversin', [expr]);
CypherFunction cosh(CypherCompilable expr) => CypherFunction('cosh', [expr]);
CypherFunction sinh(CypherCompilable expr) => CypherFunction('sinh', [expr]);
CypherFunction tanh(CypherCompilable expr) => CypherFunction('tanh', [expr]);
CypherFunction coth(CypherCompilable expr) => CypherFunction('coth', [expr]);

CypherFunction round(CypherCompilable expr,
    [CypherCompilable? precision, CypherCompilable? mode]) {
  final args = [expr, if (precision != null) precision, if (mode != null) mode];
  return CypherFunction('round', args);
}
