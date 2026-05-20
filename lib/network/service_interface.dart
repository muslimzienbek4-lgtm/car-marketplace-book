import '../models/car.dart';
import 'model_response.dart';

abstract class ServiceInterface {
  Future<Result<List<Car>>> queryCars();
}