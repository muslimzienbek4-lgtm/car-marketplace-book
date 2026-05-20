import 'package:flutter/material.dart';
import '../constants.dart';

class ColorButton extends StatelessWidget {
  const ColorButton({
    super.key,
    required this.changeColor,
    required this.colorSelected,
  });

  final Future<void> Function(int value) changeColor;
  final ColorSelection colorSelected;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<int>(
      icon: const Icon(Icons.palette_outlined),
      onSelected: (value) async {
        await changeColor(value);
      },
      itemBuilder: (context) {
        return List.generate(
          ColorSelection.values.length,
              (index) => PopupMenuItem<int>(
            value: index,
            child: Text(ColorSelection.values[index].label),
          ),
        );
      },
    );
  }
}