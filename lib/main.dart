import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';
import 'constants.dart';
import 'home.dart';
import 'models/app_settings.dart';
import 'models/car.dart';
import 'models/car_repository.dart';
import 'models/favorites_manager.dart';
import 'repositories/memory_car_repository.dart';
import 'screens/booking_screen.dart';
import 'screens/car_detail_screen.dart';
import 'screens/chat_screen.dart';
import 'screens/compare_screen.dart';
import 'screens/login_screen.dart';
import 'screens/map_screen.dart';

final MemoryCarRepository memoryCarRepository = MemoryCarRepository();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await CarRepository.loadCars();
  memoryCarRepository.setCars(CarRepository.cars);

  await FavoritesManager.loadFavorites();

  runApp(const CarMarketplaceApp());
}

class CarMarketplaceApp extends StatefulWidget {
  const CarMarketplaceApp({super.key});

  @override
  State<CarMarketplaceApp> createState() => _CarMarketplaceAppState();
}

class _CarMarketplaceAppState extends State<CarMarketplaceApp> {
  ThemeMode themeMode = ThemeMode.light;
  ColorSelection colorSelected = ColorSelection.blueGrey;
  bool isReady = false;
  int initialTab = 0;

  @override
  void initState() {
    super.initState();
    loadSettings();
  }

  Future<void> loadSettings() async {
    themeMode = await AppSettings.loadThemeMode();
    colorSelected = await AppSettings.loadColorSelection();
    initialTab = await AppSettings.loadSelectedTab();

    if (!mounted) return;
    setState(() {
      isReady = true;
    });
  }

  Future<void> changeThemeMode(bool useLightMode) async {
    final newMode = useLightMode ? ThemeMode.light : ThemeMode.dark;
    await AppSettings.saveThemeMode(newMode);

    setState(() {
      themeMode = newMode;
    });
  }

  Future<void> changeColor(int value) async {
    final newColor = ColorSelection.values[value];
    await AppSettings.saveColorSelection(newColor);

    setState(() {
      colorSelected = newColor;
    });
  }

  late final GoRouter _router = GoRouter(
    routes: [
      GoRoute(
        path: '/login',
          builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/',
        builder: (context, state) => Home(
          changeTheme: changeThemeMode,
          changeColor: changeColor,
          colorSelected: colorSelected,
          selectedIndex: initialTab,
        ),
      ),

      GoRoute(
        path: '/car/:id',
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          final car = CarRepository.getById(id);
          return CarDetailScreen(car: car);
        },
      ),
      GoRoute(
        path: '/compare',
        builder: (context, state) => const CompareScreen(),
      ),
      GoRoute(
        path: '/booking',
        builder: (context, state) {
          final car = state.extra as Car;
          return BookingScreen(car: car);
        },
      ),
      GoRoute(
        path: '/chat',
        builder: (context, state) {
          final car = state.extra as Car;
          return ChatScreen(car: car);
        },
      ),
      GoRoute(
        path: '/map',
        builder: (context, state) {
          final car = state.extra as Car;
          return MapScreen(car: car);
        },
      ),
      GoRoute(
        path: '/:tab',
        builder: (context, state) {
          final tab = int.tryParse(state.pathParameters['tab'] ?? '0') ?? 0;
          final safeTab = (tab >= 0 && tab <= 3) ? tab : 0;

          return Home(
            changeTheme: changeThemeMode,
            changeColor: changeColor,
            colorSelected: colorSelected,
            selectedIndex: safeTab,
          );
        },
      ),
    ],
    initialLocation: '/',
  );

  @override
  Widget build(BuildContext context) {
    if (!isReady) {
      return const MaterialApp(
        home: Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
      );
    }

    return MaterialApp.router(
      title: 'Car Marketplace',
      debugShowCheckedModeBanner: false,
      themeMode: themeMode,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: colorSelected.color,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: colorSelected.color,
        brightness: Brightness.dark,
      ),
      routerConfig: _router,
    );
  }
}