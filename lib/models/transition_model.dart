enum TypeTransation { gain, expense }

class TransitionModel {
  TransitionModel(this.valule, this.type);

  final double valule;
  final TypeTransation type;
  double get valuleTransation =>
      (type == TypeTransation.gain ? valule : valule * -1);
}

class Transations {
  List<TransitionModel> transations = [];
  List<TransitionModel> get allTransations => transations;

  List<TransitionModel> addTransation(TransitionModel transation) {
    transations.add(transation);
    return transations;
  }
}
