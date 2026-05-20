import 'package:flutter_test/flutter_test.dart';

class TestCar {
  final String brand;
  final String model;
  final int price;

  TestCar({
    required this.brand,
    required this.model,
    required this.price,
  });
}

List<TestCar> filterCarsByBrand(List<TestCar> cars, String brand) {
  return cars.where((car) => car.brand == brand).toList();
}

int calculateTotalPrice(List<TestCar> cars) {
  return cars.fold(0, (sum, car) => sum + car.price);
}

void main() {
  group('Car logic unit tests', () {
    test('filterCarsByBrand returns only selected brand cars', () {
      final cars = [
        TestCar(brand: 'Toyota', model: 'Camry', price: 12000),
        TestCar(brand: 'BMW', model: 'X5', price: 30000),
        TestCar(brand: 'Toyota', model: 'Corolla', price: 10000),
      ];

      final result = filterCarsByBrand(cars, 'Toyota');

      expect(result.length, 2);
      expect(result.every((car) => car.brand == 'Toyota'), true);
    });

    test('calculateTotalPrice returns correct sum', () {
      final cars = [
        TestCar(brand: 'Toyota', model: 'Camry', price: 12000),
        TestCar(brand: 'BMW', model: 'X5', price: 30000),
      ];

      final result = calculateTotalPrice(cars);

      expect(result, 42000);
    });
  });
}