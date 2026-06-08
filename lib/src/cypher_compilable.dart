import 'environment.dart';

abstract interface class CypherCompilable {
  String getCypher(CypherEnvironment env);
}
