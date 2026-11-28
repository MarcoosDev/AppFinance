import 'package:flutter/material.dart';
import 'package:app_financeiro_autoral/config/app_colors.dart';

class ButtonKeyPad extends StatelessWidget {
  const ButtonKeyPad({super.key, required this.onTap, required this.label});
  final Object label;
  final Function onTap;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(5),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => {onTap(label)},
          borderRadius: BorderRadius.circular(20),
          child: Ink(
            width: 120,
            height: 90,

            decoration: BoxDecoration(
              color: (label is int
                  ? ThemeApp.escurecer(theme.backgroundAnalytics, 0.1)
                  : ThemeApp.escurecer(theme.primary, 0.05)),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: Text(
                label.toString(),
                style: TextStyle(
                  fontSize: 40,
                  color: (label is int
                      ? theme.background
                      : theme.iconsButtonsFlutuant),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
