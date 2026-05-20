import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;

import '../models/car.dart';
import 'model_response.dart';
import 'service_interface.dart';

class CarService implements ServiceInterface {
  static const String apiUrl =
      'https://raw.githubusercontent.com/muslimzienbek4-lgtm/car_marketplace_api/main/cars.json';

  @override
  Future<Result<List<Car>>> queryCars() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);

        final cars = jsonList
            .map((e) => Car.fromJson(e as Map<String, dynamic>))
            .toList();

        return Success(cars);
      } else {
        log('Car API error: ${response.statusCode}');
        return Error(Exception('Failed to load cars'));
      }
    } catch (e) {
      log('Car API exception: $e');
      return Error(Exception(e.toString()));
    }
  }
}