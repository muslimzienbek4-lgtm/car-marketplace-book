import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'constants.dart';
import 'models/app_settings.dart';
import 'screens/account_page.dart';
import 'screens/explore_page.dart';
import 'screens/orders_page.dart';
import 'screens/favorites_page.dart';
import 'widgets/color_button.dart';
import 'widgets/theme_button.dart';

class Home extends StatefulWidget {
  const Home({
    super.key,
    required this.changeTheme,
    required this.changeColor,
    required this.colorSelected,
    required this.selectedIndex,
  });

  final Future<void> Function(bool useLightMode) changeTheme;
  final Future<void> Function(int value) changeColor;
  final ColorSelection colorSelected;
  final int selectedIndex;

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late int tab;

  late final List<NavigationDestination> destinations = const [
    NavigationDestination(
      icon: Icon(Icons.explore_outlined),
      selectedIcon: Icon(Icons.explore),
      label: 'Explore',
    ),
    NavigationDestination(
      icon: Icon(Icons.favorite_border),
      selectedIcon: Icon(Icons.favorite),
      label: 'Favorites',
    ),
    NavigationDestination(
      icon: Icon(Icons.list_alt_outlined),
      selectedIcon: Icon(Icons.list_alt),
      label: 'Orders',
    ),
    NavigationDestination(
      icon: Icon(Icons.person_outline),
      selectedIcon: Icon(Icons.person),
      label: 'Account',
    ),
  ];

  @override
  void initState() {
    super.initState();
    tab = widget.selectedIndex;
    AppSettings.saveSelectedTab(tab);
  }

  @override
  void didUpdateWidget(covariant Home oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedIndex != widget.selectedIndex) {
      tab = widget.selectedIndex;
    }
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      const ExplorePage(),
      const FavoritesPage(),
      const OrdersPage(),
      AccountPage(
        changeTheme: widget.changeTheme,
        changeColor: widget.changeColor,
        colorSelected: widget.colorSelected,
      ),
    ];

    final titles = [
      'Car Marketplace',
      'Favorites',
      'My Orders',
      'Account',
    ];

    return Scaffold(
      appBar: AppBar(
        elevation: 2,
        title: Text(
          titles[tab],
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        actions: [
          ThemeButton(changeThemeMode: widget.changeTheme),
          ColorButton(
            changeColor: widget.changeColor,
            colorSelected: widget.colorSelected,
          ),
        ],
      ),
      body: IndexedStack(
        index: tab,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (index) async {
          setState(() {
            tab = index;
          });
          await AppSettings.saveSelectedTab(index);
          if (!context.mounted) return;
          context.go('/$index');
        },
        destinations: destinations,
      ),
    );
  }
}