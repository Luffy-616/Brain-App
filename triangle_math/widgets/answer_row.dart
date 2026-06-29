// answer_row.dart

import 'package:flutter/material.dart';

import 'option_button.dart';

class AnswerRow extends StatelessWidget {
  final List<int> options;

  final Function(int) onSelected;

  const AnswerRow({
    super.key,
    required this.options,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment:
          MainAxisAlignment.spaceEvenly,
      children: options
          .map(
            (option) => Expanded(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 6,
                ),
                child: OptionButton(
                  value: option,
                  onTap: () =>
                      onSelected(option),
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}