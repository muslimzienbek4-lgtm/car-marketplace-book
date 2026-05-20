import 'package:flutter_test/flutter_test.dart';

class Car {
  final int id;
  final String brand;
  final String model;
  final int price;

  Car({
    required this.id,
    required this.brand,
    required this.model,
    required this.price,
  });
}

class CarRepository {
  final List<Car> cars;

  CarRepository(this.cars);

  List<Car> getAllCars() {
    return cars;
  }

  List<Car> searchByBrand(String brand) {
    return cars.where((car) => car.brand == brand).toList();
  }

  List<Car> getCarsCheaperThan(int maxPrice) {
    return cars.where((car) => car.price <= maxPrice).toList();
  }
}

void main() {
  group('CarRepository tests', () {
    late CarRepository repository;

    setUp(() {
      repository = CarRepository([
        Car(id: 1, brand: 'Toyota', model: 'Camry', price: 12000000),
        Car(id: 2, brand: 'BMW', model: 'X5', price: 35000000),
        Car(id: 3, brand: 'Toyota', model: 'Corolla', price: 10000000),
      ]);
    });

    test('getAllCars returns all cars', () {
      final result = repository.getAllCars();

      expect(result.length, 3);
    });

    test('searchByBrand returns only selected brand', () {
      final result = repository.searchByBrand('Toyota');

      expect(result.length, 2);
      expect(result.every((car) => car.brand == 'Toyota'), true);
    });

    test('getCarsCheaperThan returns cars under max price', () {
      final result = repository.getCarsCheaperThan(15000000);

      expect(result.length, 2);
      expect(result.every((car) => car.price <= 15000000), true);
    });
  });
}