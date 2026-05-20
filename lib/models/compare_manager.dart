import 'car.dart';

class CompareManager {
  static final List<Car> _selectedCars = [];

  static List<Car> get selectedCars => List.unmodifiable(_selectedCars);

  static bool isSelected(Car car) {
    return _selectedCars.any((item) => item.id == car.id);
  }

  static bool canAddMore() {
    return _selectedCars.length < 2;
  }

  static void toggleCar(Car car) {
    final exists = _selectedCars.any((item) => item.id == car.id);

    if (exists) {
      _selectedCars.removeWhere((item) => item.id == car.id);
    } else {
      if (_selectedCars.length < 2) {
        _selectedCars.add(car);
      }
    }
  }

  static void clear() {
    _selectedCars.clear();
  }
}