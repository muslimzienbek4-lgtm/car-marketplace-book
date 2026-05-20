import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../constants.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({
    super.key,
    required this.changeTheme,
    required this.changeColor,
    required this.colorSelected,
  });

  final void Function(bool useLightMode) changeTheme;
  final void Function(int value) changeColor;
  final ColorSelection colorSelected;

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const SizedBox(height: 12),
        const CircleAvatar(
          radius: 42,
          child: Icon(Icons.person, size: 40),
        ),
        const SizedBox(height: 12),
        Text(
          'Dimash',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 4),
        Text(
          'Car Marketplace User',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 24),
        Card(
          child: SwitchListTile(
            title: const Text('Light theme'),
            subtitle: const Text('Switch between light and dark mode'),
            value: isLight,
            onChanged: changeTheme,
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: ListTile(
            leading: Icon(Icons.palette, color: colorSelected.color),
            title: const Text('Current accent color'),
            subtitle: Text(colorSelected.label),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Log out'),
            subtitle: const Text('Return to login screen'),
            onTap: () {
              context.go('/login');
            },
          ),
        ),
      ],
    );
  }
}