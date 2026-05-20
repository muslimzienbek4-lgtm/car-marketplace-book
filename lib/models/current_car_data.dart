import 'car.dart';

class CurrentCarData {
  final List<Car> currentCars;
  final List<Car> favoriteCars;

  const CurrentCarData({
    this.currentCars = const [],
    this.favoriteCars = const [],
  });

  CurrentCarData copyWith({
    List<Car>? currentCars,
    List<Car>? favoriteCars,
  }) {
    return CurrentCarData(
      currentCars: currentCars ?? this.currentCars,
      favoriteCars: favoriteCars ?? this.favoriteCars,
    );
  }
}