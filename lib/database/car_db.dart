import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'car_db.g.dart';

class DbFavoriteCar extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get carId => integer()();
  TextColumn get name => text()();
  RealColumn get price => real()();
}

class DbRecentCar extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get carId => integer()();
  TextColumn get name => text()();
  DateTimeColumn get viewedAt => dateTime()();
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'car_marketplace.sqlite'));
    return NativeDatabase(file);
  });
}

@DriftDatabase(
  tables: [DbFavoriteCar, DbRecentCar],
  daos: [FavoriteCarDao],
)
class CarDatabase extends _$CarDatabase {
  CarDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  Future<List<DbRecentCarData>> findAllRecentCars() {
    return (select(dbRecentCar)
      ..orderBy([
            (tbl) => OrderingTerm(
          expression: tbl.viewedAt,
          mode: OrderingMode.desc,
        ),
      ])
      ..limit(10))
        .get();
  }

  Future<int> insertRecentCar(DbRecentCarCompanion car) {
    return into(dbRecentCar).insert(car);
  }

  Future<int> deleteRecentByCarId(int carId) {
    return (delete(dbRecentCar)..where((tbl) => tbl.carId.equals(carId))).go();
  }

  Future<int> clearRecentCars() {
    return delete(dbRecentCar).go();
  }
}

@DriftAccessor(tables: [DbFavoriteCar])
class FavoriteCarDao extends DatabaseAccessor<CarDatabase>
    with _$FavoriteCarDaoMixin {
  FavoriteCarDao(super.db);

  Future<List<DbFavoriteCarData>> findAllFavorites() {
    return select(dbFavoriteCar).get();
  }

  Stream<List<DbFavoriteCarData>> watchAllFavorites() {
    return select(dbFavoriteCar).watch();
  }

  Future<int> insertFavorite(Insertable<DbFavoriteCarData> car) {
    return into(dbFavoriteCar).insert(car);
  }

  Future<int> deleteFavoriteByCarId(int carId) {
    return (delete(dbFavoriteCar)..where((tbl) => tbl.carId.equals(carId))).go();
  }
}