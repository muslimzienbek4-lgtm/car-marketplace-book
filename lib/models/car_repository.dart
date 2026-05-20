import 'dart:convert';

import 'package:flutter/services.dart';

import '../network/car_service.dart';
import '../network/model_response.dart';
import 'car.dart';

class CarRepository {
  static List<Car> cars = [];

  static Future<void> loadCars() async {
    final service = CarService();
    final result = await service.queryCars();

    if (result is Success<List<Car>>) {
      cars = result.value;
      return;
    }

    final jsonString = await rootBundle.loadString('assets/cars.json');
    final List<dynamic> jsonList = jsonDecode(jsonString);

    cars = jsonList
        .map((e) => Car.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  static Car getById(int id) {
    return cars.firstWhere((car) => car.id == id);
  }
}