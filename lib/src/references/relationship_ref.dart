import 'variable.dart';

class RelationshipRef extends Variable {
  RelationshipRef() : super(prefix: 'this');
}

class NamedRelationship extends RelationshipRef implements NamedReference {
  @override
  final String id;

  NamedRelationship(this.id);
}
