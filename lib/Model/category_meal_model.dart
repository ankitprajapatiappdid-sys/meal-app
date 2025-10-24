class CategoryMealModel {
  final List<Meals>? categoryMeals;

  CategoryMealModel({this.categoryMeals});

  factory CategoryMealModel.fromJson(Map<String, dynamic> json) {
    return CategoryMealModel(
      categoryMeals: json['meals'] != null
          ? List<Meals>.from(
              json['meals'].map((item) => Meals.fromJson(item)))
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (categoryMeals != null)
        'meals': categoryMeals!.map((item) => item.toJson()).toList(),
    };
  }
}

class Meals {
  String? strMeal;
  String? strMealThumb;
  String? idMeal;

  Meals({
    this.strMeal,
    this.strMealThumb,
    this.idMeal,
  });

  factory Meals.fromJson(Map<String, dynamic> json) {
    return Meals(
      strMeal: json['strMeal'],
      strMealThumb: json['strMealThumb'],
      idMeal: json['idMeal'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'strMeal': strMeal,
      'strMealThumb': strMealThumb,
      'idMeal': idMeal,
    };
  }
}
