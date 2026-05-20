import 'car.dart';

class RecentlyViewedManager {
  static final List<Car> _recentCars = [];

  static List<Car> get recentCars => List.unmodifiable(_recentCars);

  static void addCar(Car car) {
    _recentCars.removeWhere((item) => item.id == car.id);
    _recentCars.insert(0, car);

    if (_recentCars.length > 5) {
      _recentCars.removeLast();
    }
  }
}