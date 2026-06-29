import 'package:flutter/material.dart';

class ArithmeticOptionRow extends StatelessWidget {
  final List<int> options;
  final Function(int) onSelected;

  const ArithmeticOptionRow({
    super.key,
    required this.options,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
        options.length,
        (index) {
          return Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 8,
            ),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () =>
                    onSelected(options[index]),
                child: Text(
                  options[index].toString(),
                  style: const TextStyle(
                    fontSize: 22,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}