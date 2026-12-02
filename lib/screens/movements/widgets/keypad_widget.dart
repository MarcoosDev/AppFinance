import 'package:app_financeiro_autoral/screens/movements/widgets/button_keypad_widget.dart';
import 'package:flutter/material.dart';
import 'package:app_financeiro_autoral/config/app_colors.dart';

class KeypadWidget extends StatefulWidget {
  const KeypadWidget({super.key, required this.centavos, required this.onTap});
  final int centavos;
  final Function onTap;
  @override
  State<KeypadWidget> createState() => _KeypadWidgetState();
}

class _KeypadWidgetState extends State<KeypadWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 60,
      children: [
        Row(
          spacing: 20,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [],
        ),

        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: theme.backgroundAnalytics,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(5),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: ButtonKeyPad(
                        label: Icons.delete,
                        onTap: widget.onTap,
                      ),
                    ),
                    Expanded(
                      child: ButtonKeyPad(
                        label: Icons.backspace,
                        onTap: widget.onTap,
                      ),
                    ),
                    Expanded(
                      child: ButtonKeyPad(
                        label: Icons.keyboard_return,
                        onTap: widget.onTap,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: ButtonKeyPad(label: 7, onTap: widget.onTap),
                    ),
                    Expanded(
                      child: ButtonKeyPad(label: 8, onTap: widget.onTap),
                    ),
                    Expanded(
                      child: ButtonKeyPad(label: 9, onTap: widget.onTap),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: ButtonKeyPad(label: 4, onTap: widget.onTap),
                    ),
                    Expanded(
                      child: ButtonKeyPad(label: 5, onTap: widget.onTap),
                    ),
                    Expanded(
                      child: ButtonKeyPad(label: 6, onTap: widget.onTap),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: ButtonKeyPad(label: 1, onTap: widget.onTap),
                    ),
                    Expanded(
                      child: ButtonKeyPad(label: 2, onTap: widget.onTap),
                    ),
                    Expanded(
                      child: ButtonKeyPad(label: 3, onTap: widget.onTap),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: ButtonKeyPad(label: 0, onTap: widget.onTap),
                    ),
                    Expanded(
                      child: ButtonKeyPad(
                        label: Icons.arrow_right_alt,
                        onTap: widget.onTap,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
