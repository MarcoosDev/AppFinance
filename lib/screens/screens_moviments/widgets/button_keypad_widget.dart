import 'package:flutter/material.dart';
import 'package:app_financeiro_autoral/config/app_colors.dart';

class ButtonKeyPad extends StatelessWidget {
  const ButtonKeyPad({super.key, required this.onTap, required this.label});
  final dynamic label;
  final Function onTap;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => {onTap(label)},
            borderRadius: BorderRadius.circular(20),
            child: Ink(
              height: 100,

              decoration: BoxDecoration(
                color: (label is IconData
                    ? (label == Icons.delete
                          ? ThemeApp.clarear(Colors.red, 0.01)
                          : ThemeApp.escurecer(theme.primary, 0.05))
                    : ThemeApp.escurecer(theme.backgroundAnalytics, 0.1)),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: (label is String || label is int
                    ? Text(
                        label.toString(),
                        style: TextStyle(
                          fontSize: 40,
                          color: ThemeApp.clarear(
                            theme.backgroundButtonsFlutuant,
                            0.05,
                          ),
                        ),
                      )
                    : Icon(
                        label,
                        size: 40,
                        color: ThemeApp.clarear(theme.backgroundAnalytics, 0.1),
                      )),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
