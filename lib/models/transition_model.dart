enum TypeTransation { gain, expense }

class TransitionModel {
  final double valule;
  final TypeTransation type;
  TransitionModel(this.valule, this.type);
  double get valuleTransation =>
      (type == TypeTransation.gain ? valule : valule * -1);
}
