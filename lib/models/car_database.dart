import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class CarDatabase {
  static final CarDatabase instance = CarDatabase._init();

  static Database? _database;

  CarDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDB('car_marketplace.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE favorite_cars (
        id TEXT PRIMARY KEY
      )
    ''');

    await db.execute('''
      CREATE TABLE recent_cars (
        id TEXT PRIMARY KEY,
        viewed_at TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE local_reviews (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        car_id TEXT NOT NULL,
        username TEXT NOT NULL,
        review TEXT NOT NULL,
        rating INTEGER NOT NULL,
        created_at TEXT NOT NULL
      )
    ''');
  }

  Future<void> addFavorite(String carId) async {
    final db = await database;

    await db.insert(
      'favorite_cars',
      {'id': carId},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> removeFavorite(String carId) async {
    final db = await database;

    await db.delete(
      'favorite_cars',
      where: 'id = ?',
      whereArgs: [carId],
    );
  }

  Future<List<String>> getFavoriteIds() async {
    final db = await database;

    final result = await db.query('favorite_cars');

    return result.map((row) => row['id'] as String).toList();
  }

  Future<bool> isFavorite(String carId) async {
    final db = await database;

    final result = await db.query(
      'favorite_cars',
      where: 'id = ?',
      whereArgs: [carId],
    );

    return result.isNotEmpty;
  }

  Future<void> addRecentCar(String carId) async {
    final db = await database;

    await db.insert(
      'recent_cars',
      {
        'id': carId,
        'viewed_at': DateTime.now().toIso8601String(),
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<String>> getRecentCarIds() async {
    final db = await database;

    final result = await db.query(
      'recent_cars',
      orderBy: 'viewed_at DESC',
      limit: 10,
    );

    return result.map((row) => row['id'] as String).toList();
  }

  Future<void> addLocalReview({
    required String carId,
    required String username,
    required String review,
    required int rating,
  }) async {
    final db = await database;

    await db.insert(
      'local_reviews',
      {
        'car_id': carId,
        'username': username,
        'review': review,
        'rating': rating,
        'created_at': DateTime.now().toIso8601String(),
      },
    );
  }

  Future<List<Map<String, dynamic>>> getLocalReviews(String carId) async {
    final db = await database;

    return await db.query(
      'local_reviews',
      where: 'car_id = ?',
      whereArgs: [carId],
      orderBy: 'created_at DESC',
    );
  }

  Future<void> deleteLocalReview(int id) async {
    final db = await database;

    await db.delete(
      'local_reviews',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> clearAllData() async {
    final db = await database;

    await db.delete('favorite_cars');
    await db.delete('recent_cars');
    await db.delete('local_reviews');
  }

  Future<void> close() async {
    final db = await database;
    await db.close();
  }
}