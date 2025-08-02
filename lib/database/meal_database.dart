import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/meal.dart';

class MealDatabase {
  MealDatabase._();

  static final MealDatabase db = MealDatabase._();
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await initDB();
    return _database!;
  }

  Future<Database> initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'meals.db');

    return await openDatabase(path, // Proxy AI
        onCreate: _onCreate,
        version: 1);
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE meals (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        mealTitle TEXT, mealImage TEXT, mealPrice REAL, mealQuantity INTEGER
      )
    ''');
  }

  Future<void> insertMeal(Meal meal) async {
    final db = await database;
    db.insert("meals", meal.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<Meal>> getAllMeals() async {
    final dbMeals = await database;
    var res = await dbMeals.query("meals");

    return res.map((map) => Meal.fromMap(map)).toList();
  }

  Future<void> updateMealQuantity(int id, int quantity) async {
    final db = await database;
    await db.update(
      'meals',
      {'mealQuantity': quantity},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future close() async {
    final db = await database;
    db.close();
  }
}
