class Meal {
  final int? id;
  final String mealTitle;
  final String mealImage;
  final double mealPrice;
  int mealQuantity;

  Meal({
    this.id,
    required this.mealTitle,
    required this.mealImage,
    required this.mealPrice,
    required this.mealQuantity,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'mealTitle': mealTitle,
      'mealImage': mealImage,
      'mealPrice': mealPrice,
      'mealQuantity': mealQuantity,
    };
  }

  factory Meal.fromMap(Map<String, dynamic> map) {
    return Meal(
      id: map['id'],
      mealTitle: map['mealTitle'],
      mealImage: map['mealImage'],
      mealPrice: map['mealPrice'],
      mealQuantity: map['mealQuantity'],
    );
  }
}
