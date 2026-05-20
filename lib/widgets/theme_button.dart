import 'package:flutter/material.dart';

class ThemeButton extends StatelessWidget {
  const ThemeButton({
    super.key,
    required this.changeThemeMode,
  });

  final Future<void> Function(bool useLightMode) changeThemeMode;

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;

    return IconButton(
      onPressed: () async {
        await changeThemeMode(!isLight);
      },
      icon: Icon(isLight ? Icons.dark_mode : Icons.light_mode),
    );
  }
}