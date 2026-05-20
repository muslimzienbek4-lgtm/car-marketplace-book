import '../models/car.dart';

abstract class CarRepository {
  List<Car> getAllCars();
  List<Car> getFavorites();

  void addToFavorites(Car car);
  void removeFromFavorites(Car car);
}