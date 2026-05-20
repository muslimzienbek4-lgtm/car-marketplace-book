import 'package:flutter/material.dart';
import '../models/favorites_manager.dart';
import '../models/car.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<Car>>(
      stream: FavoritesManager.favoritesStream,
      builder: (context, snapshot) {
        final favorites = snapshot.data ?? [];

        if (favorites.isEmpty) {
          return const Center(
            child: Text(
              'No favorite cars',
              style: TextStyle(fontSize: 22),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: favorites.length,
          itemBuilder: (context, index) {
            final car = favorites[index];

            return Dismissible(
              key: ValueKey(car.id),
              onDismissed: (_) {
                FavoritesManager.toggleFavorite(car);
              },
              background: Container(color: Colors.red),
              child: Card(
                child: ListTile(
                  leading: const Icon(Icons.favorite, color: Colors.red),
                  title: Text(car.name),
                  subtitle: Text('${car.price} ₸'),
                ),
              ),
            );
          },
        );
      },
    );
  }
}