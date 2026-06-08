import '../expressions/has_label.dart';
import 'variable.dart';

class NodeRef extends Variable {
  NodeRef() : super(prefix: 'this');

  HasLabel hasLabel(String label) => HasLabel(this, [label]);

  HasLabel hasLabels(List<String> labels) => HasLabel(this, labels);
}

class NamedNode extends NodeRef implements NamedReference {
  @override
  final String id;

  NamedNode(this.id);

  String get name => id;
}
