import 'package:flutter/foundation.dart';

import '../database/meal_database.dart';
import '../models/meal.dart';

class MealProvider extends ChangeNotifier {
  List<Meal> _meals = [];

  List<Meal> get meals => _meals;

  double get total =>
      _meals.fold(0, (sum, item) => sum + (item.mealPrice * item.mealQuantity));

  MealProvider() {
    getMeals();
  }

  Future<void> getMeals() async {
    final dbMeals = await MealDatabase.db.getAllMeals();
    if (dbMeals.isNotEmpty) {
      _meals = dbMeals;
    } else {
      _meals = [
        Meal(
            id: 1,
            mealTitle: 'Classic Burger',
            mealImage: 'assets/classic_burger.png',
            mealPrice: 25.57,
            mealQuantity: 0),
        Meal(
            id: 2,
            mealTitle: 'Chess Burger',
            mealImage: 'assets/chess_burger.png',
            mealPrice: 27.65,
            mealQuantity: 0),
        Meal(
            id: 3,
            mealTitle: 'Chicken Burger',
            mealImage: 'assets/chicken_burger.png',
            mealPrice: 24.39,
            mealQuantity: 0),
        Meal(
            id: 4,
            mealTitle: 'Smash Burger',
            mealImage: 'assets/smash_burger.png',
            mealPrice: 27.43,
            mealQuantity: 0),
        Meal(
            id: 5,
            mealTitle: 'Veggie Burger',
            mealImage: 'assets/veggie_burger.png',
            mealPrice: 26.57,
            mealQuantity: 0),
        Meal(
            id: 6,
            mealTitle: 'Double Burger',
            mealImage: 'assets/burger_double.png',
            mealPrice: 29.57,
            mealQuantity: 0),
        Meal(
            id: 7,
            mealTitle: 'Double Chicken Burger',
            mealImage: 'assets/double_chicken_burger.png',
            mealPrice: 29.57,
            mealQuantity: 0),
        Meal(
            id: 8,
            mealTitle: 'Double Burger Combo',
            mealImage: 'assets/double_burger_combo.png',
            mealPrice: 29.57,
            mealQuantity: 0),
        Meal(
            id: 9,
            mealTitle: 'Burger and Fries',
            mealImage: 'assets/burger_and_fries.png',
            mealPrice: 29.57,
            mealQuantity: 0),
        Meal(
            id: 10,
            mealTitle: 'Hot Dog',
            mealImage: 'assets/hot_dog.png',
            mealPrice: 29.57,
            mealQuantity: 0),
        Meal(
            id: 11,
            mealTitle: 'Fries',
            mealImage: 'assets/fries.png',
            mealPrice: 29.57,
            mealQuantity: 0),
      ];
      for (final meal in _meals) {
        await MealDatabase.db.insertMeal(meal);
      }
    }
    notifyListeners();
  }

  void increaseQuantity(Meal meal) {
    meal.mealQuantity++;
    MealDatabase.db.updateMealQuantity(meal.id!, meal.mealQuantity);
    notifyListeners();
  }

  void decreaseQuantity(Meal meal) {
    if (meal.mealQuantity > 0) {
      meal.mealQuantity--;
      MealDatabase.db.updateMealQuantity(meal.id!, meal.mealQuantity);
      notifyListeners();
    }
  }
}
