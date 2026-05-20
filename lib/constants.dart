import 'package:flutter/material.dart';

enum ColorSelection {
  blueGrey('Blue Grey', Colors.blueGrey),
  blue('Blue', Colors.blue),
  teal('Teal', Colors.teal),
  green('Green', Colors.green),
  orange('Orange', Colors.orange),
  red('Red', Colors.red),
  purple('Purple', Colors.purple);

  const ColorSelection(this.label, this.color);

  final String label;
  final Color color;
}