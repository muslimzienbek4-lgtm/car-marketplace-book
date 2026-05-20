import 'dart:async';

import '../database/car_db.dart';
import 'car.dart';
import 'car_repository.dart';

class RecentCarsManager {
  static final CarDatabase _db = CarDatabase();

  static final StreamController<List<Car>> _controller =
  StreamController<List<Car>>.broadcast();

  static List<Car> _recentCars = [];

  static Stream<List<Car>> get recentCarsStream => _controller.stream;

  static List<Car> get recentCars => _recentCars;

  static Future<void> loadRecentCars() async {
    final dbRecentCars = await _db.findAllRecentCars();

    _recentCars = dbRecentCars.map((dbCar) {
      return CarRepository.cars.firstWhere(
            (car) => car.id == dbCar.carId,
      );
    }).toList();

    _controller.add(_recentCars);
  }

  static Future<void> addRecentCar(Car car) async {
    await _db.deleteRecentByCarId(car.id);

    await _db.insertRecentCar(
      DbRecentCarCompanion.insert(
        carId: car.id,
        name: car.name,
        viewedAt: DateTime.now(),
      ),
    );

    await loadRecentCars();
  }

  static Future<void> clearRecentCars() async {
    await _db.clearRecentCars();
    _recentCars = [];
    _controller.add(_recentCars);
  }

  static Future<void> dispose() async {
    await _controller.close();
  }
}