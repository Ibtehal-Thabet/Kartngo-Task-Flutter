import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/meal_provider.dart';
import 'MealCard.dart';

class BestOffersPage extends StatefulWidget {
  const BestOffersPage({super.key});

  @override
  State<BestOffersPage> createState() => _BestOffersPageState();
}

class _BestOffersPageState extends State<BestOffersPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
        () => Provider.of<MealProvider>(context, listen: false).getMeals());
  }

  @override
  Widget build(BuildContext context) {
    final mealProvider = Provider.of<MealProvider>(context);
    final meals = mealProvider.meals;

    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Column(
        children: [
          // Grid
          Expanded(
            child: meals.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : GridView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 1.08,
                    ),
                    itemCount: meals.length,
                    itemBuilder: (context, index) {
                      final meal = meals[index];
                      return MealCard(
                        meal: meal,
                        onAdd: () => mealProvider.increaseQuantity(meal),
                        onRemove: () => mealProvider.decreaseQuantity(meal),
                      );
                    },
                  ),
          ),

          // Cart Bar
          mealProvider.total > 0
              ? Container(
                  margin: const EdgeInsets.symmetric(horizontal: 12),
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors
                        .blue.shade400, // Background for the whole tab bar
                    borderRadius: BorderRadius.circular(30), // Make it rounded
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          IconButton(
                              onPressed: () {},
                              icon: const Icon(Icons.arrow_back_ios_new,
                                  color: Colors.white)),
                          const Text("عرض السلة",
                              style:
                                  TextStyle(color: Colors.white, fontSize: 18)),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal:
                                16.0), // Adds 16 pixels of padding on all sides
                        child: Text(
                          "${mealProvider.total.toStringAsFixed(2)} SAR",
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                )
              : const SizedBox.shrink(),
          const SizedBox(height: 8)
        ],
      ),
    );
  }

// void updateMealQuantity(Meal meal, int change) async {
//   setState(() {
//     meal.mealQuantity += change;
//     if (meal.mealQuantity < 0) meal.mealQuantity = 0;
//   });
//   await MealDatabase.db.updateMealQuantity(meal.id!, meal.mealQuantity);
// }
}
