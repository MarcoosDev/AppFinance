import 'package:app_financeiro_autoral/screens/screens_moviments/widgets/button_keypad_widget.dart';
import 'package:flutter/material.dart';
import 'package:app_financeiro_autoral/config/app_colors.dart';
import 'package:intl/intl.dart';

class KeypadWidget extends StatefulWidget {
  const KeypadWidget({super.key, required this.centavos, required this.onTap});
  final int centavos;
  final Function onTap;
  @override
  State<KeypadWidget> createState() => _KeypadWidgetState();
}

class _KeypadWidgetState extends State<KeypadWidget> {
  final _fmt = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 60,
      children: [
        Row(
          spacing: 20,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              reverse: true,
              physics: const BouncingScrollPhysics(),
              child: Text(
                _fmt.format(widget.centavos / 100),
                maxLines: 1,
                softWrap: false,
                style: TextStyle(
                  fontSize: 50,
                  color: theme.iconsButtonsFlutuant,
                  fontFamily: "TitanOne",
                ),
              ),
            ),
          ],
        ),

        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: theme.backgroundAnalytics,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(10),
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
                      child: ButtonKeyPad(label: 9, onTap: widget.onTap),
                    ),
                    Expanded(
                      child: ButtonKeyPad(label: 8, onTap: widget.onTap),
                    ),
                    Expanded(
                      child: ButtonKeyPad(label: 7, onTap: widget.onTap),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: ButtonKeyPad(label: 6, onTap: widget.onTap),
                    ),
                    Expanded(
                      child: ButtonKeyPad(label: 5, onTap: widget.onTap),
                    ),
                    Expanded(
                      child: ButtonKeyPad(label: 4, onTap: widget.onTap),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: ButtonKeyPad(label: 3, onTap: widget.onTap),
                    ),
                    Expanded(
                      child: ButtonKeyPad(label: 2, onTap: widget.onTap),
                    ),
                    Expanded(
                      child: ButtonKeyPad(label: 1, onTap: widget.onTap),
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
