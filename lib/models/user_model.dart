import 'package:app_financeiro_autoral/config/enum_colors.dart';
import 'package:app_financeiro_autoral/models/transition_model.dart';

class UserModel {
  UserModel({
    required this.name,
    required this.saldoInicial,
    required this.corThema,
  });

  String name;
  Transations transations = Transations();
  double saldoInicial;
  OptionsColor corThema;

  void removerSaldo(double valor) {
    transations.addTransation(TransitionModel(valor, TypeTransation.expense));
    saldoInicial -= valor;
  }

  void adicionarSaldo(double valor) {
    transations.addTransation(TransitionModel(valor, TypeTransation.gain));
    saldoInicial += valor;
  }
}
