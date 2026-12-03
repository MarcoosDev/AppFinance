import 'package:app_financeiro_autoral/routes/app_routes.dart';
import 'package:app_financeiro_autoral/screens/movements/widgets/keypad_widget.dart';
import 'package:flutter/material.dart';
import 'package:app_financeiro_autoral/config/app_colors.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class GainScreen extends StatefulWidget {
  const GainScreen({super.key});

  @override
  State<GainScreen> createState() => _GainScreenState();
}

class _GainScreenState extends State<GainScreen> {
  final _fmt = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');
  int centavos = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ThemeApp.escurecer(theme.primary, 0.1),
        iconTheme: IconThemeData(color: theme.iconsButtonsFlutuant),
      ),
      backgroundColor: ThemeApp.escurecer(theme.primary, 0.1),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: Column(
              spacing: 60,
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  reverse: true,
                  physics: const BouncingScrollPhysics(),
                  child: Text(
                    _fmt.format(centavos / 100),
                    maxLines: 1,
                    softWrap: false,
                    style: TextStyle(
                      fontSize: 50,
                      color: theme.iconsButtonsFlutuant,
                      fontFamily: "TitanOne",
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: theme.backgroundAnalytics,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(30),
                    ),
                  ),
                  child: KeypadWidget(centavos: centavos, onTap: _alterarVisor),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _alterarVisor(Object mudanca) {
    if (mudanca is IconData) {
      if (mudanca == Icons.delete) {
        setState(() => centavos = 0);
        return;
      } else if (mudanca == Icons.arrow_right_alt) {
        us.adicionarSaldo(centavos.toDouble() / 100);
        GoRouter.of(context).pop();
        return;
      } else if (mudanca == Icons.backspace) {
        setState(() => centavos = (centavos / 10).toInt());
      }
    }

    if (mudanca is int) {
      final novo = centavos * 10 + mudanca;
      if (novo > 99999999999) return;
      setState(() => centavos = novo);
    }
  }
}
