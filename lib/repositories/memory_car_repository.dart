import '../models/car.dart';
import '../models/current_car_data.dart';
import 'car_repository.dart';

class MemoryCarRepository implements CarRepository {
  CurrentCarData state = const CurrentCarData();

  @override
  List<Car> getAllCars() {
    return state.currentCars;
  }

  @override
  List<Car> getFavorites() {
    return state.favoriteCars;
  }

  void setCars(List<Car> cars) {
    state = state.copyWith(currentCars: cars);
  }

  @override
  void addToFavorites(Car car) {
    if (state.favoriteCars.contains(car)) return;

    state = state.copyWith(
      favoriteCars: [...state.favoriteCars, car],
    );
  }

  @override
  void removeFromFavorites(Car car) {
    final updated = [...state.favoriteCars];
    updated.remove(car);

    state = state.copyWith(favoriteCars: updated);
  }
}