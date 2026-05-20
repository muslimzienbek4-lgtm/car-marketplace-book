import 'dart:async';

import '../database/car_db.dart';
import 'car.dart';
import 'car_repository.dart';

class FavoritesManager {
  static final CarDatabase _db = CarDatabase();
  static final FavoriteCarDao _dao = _db.favoriteCarDao;

  static final StreamController<List<Car>> _controller =
  StreamController<List<Car>>.broadcast();

  static List<Car> _favorites = [];

  static Stream<List<Car>> get favoritesStream => _controller.stream;

  static List<Car> get favorites => _favorites;

  // 🔥 Загрузка избранного из SQLite
  static Future<void> loadFavorites() async {
    final dbFavorites = await _dao.findAllFavorites();

    _favorites = dbFavorites.map((dbCar) {
      return CarRepository.cars.firstWhere(
            (car) => car.id == dbCar.carId,
      );
    }).toList();

    _controller.add(_favorites);
  }

  // 🔥 Добавить / удалить избранное
  static Future<void> toggleFavorite(Car car) async {
    final exists = _favorites.any((c) => c.id == car.id);

    if (exists) {
      _favorites = _favorites.where((c) => c.id != car.id).toList();

      await _dao.deleteFavoriteByCarId(car.id);
    } else {
      _favorites = [..._favorites, car];

      await _dao.insertFavorite(
        DbFavoriteCarCompanion.insert(
          carId: car.id,
          name: car.name,
          price: car.price.toDouble(),
        ),
      );
    }

    _controller.add(_favorites);
  }

  // 🔥 Проверка избранного
  static bool isFavorite(Car car) {
    return _favorites.any((c) => c.id == car.id);
  }

  // 🔥 Очистить избранное
  static Future<void> clearFavorites() async {
    final favorites = await _dao.findAllFavorites();

    for (final item in favorites) {
      await _dao.deleteFavoriteByCarId(item.carId);
    }

    _favorites = [];

    _controller.add(_favorites);
  }

  // 🔥 Получить машину по id
  static Car? getById(String id) {
    try {
      return CarRepository.cars.firstWhere(
            (car) => car.id == id,
      );
    } catch (_) {
      return null;
    }
  }

  // 🔥 Закрытие stream
  static Future<void> dispose() async {
    await _controller.close();
  }
}