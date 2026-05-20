import 'package:flutter_test/flutter_test.dart';

class Car {
  final int id;
  final String brand;
  final String model;
  final int price;
  final bool isFavorite;

  Car({
    required this.id,
    required this.brand,
    required this.model,
    required this.price,
    this.isFavorite = false,
  });

  Car copyWith({
    int? id,
    String? brand,
    String? model,
    int? price,
    bool? isFavorite,
  }) {
    return Car(
      id: id ?? this.id,
      brand: brand ?? this.brand,
      model: model ?? this.model,
      price: price ?? this.price,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}

void main() {
  group('Car model tests', () {
    test('can create car model', () {
      final car = Car(
        id: 1,
        brand: 'Toyota',
        model: 'Camry',
        price: 12000000,
      );

      expect(car.id, 1);
      expect(car.brand, 'Toyota');
      expect(car.model, 'Camry');
      expect(car.price, 12000000);
      expect(car.isFavorite, false);
    });

    test('copyWith updates favorite status', () {
      final car = Car(
        id: 1,
        brand: 'Toyota',
        model: 'Camry',
        price: 12000000,
      );

      final updatedCar = car.copyWith(isFavorite: true);

      expect(updatedCar.isFavorite, true);
      expect(updatedCar.brand, 'Toyota');
    });
  });
}