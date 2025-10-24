import 'dart:developer';

import 'package:dio/dio.dart';

import '../Model/categories_model.dart';
import '../Model/category_meal_model.dart';
import '../Model/meal_detailed_model.dart';
import '../Model/searched_data_model.dart';

class ApiServices {
  Dio dio = Dio();
  Future<List<Category>> fetchCategories() async {
    const String url = "https://www.themealdb.com/api/json/v1/1/categories.php";
    Response response = await dio.get(url);

    if (response.statusCode == 200) {
      final data = response.data;

      if (data is Map<String, dynamic> && data.containsKey('categories')) {
        final List<dynamic> categoriesJson = data['categories'];

        return categoriesJson
            .map((jsonItem) =>
                Category.fromJson(jsonItem as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception('Unexpected response format');
      }
    } else {
      throw Exception(
          'Failed to fetch categories. Status: ${response.statusCode}');
    }
  }

  Future<List<Meals>> fetchCategoryMeals(String category) async {
    String url =
        "https://www.themealdb.com/api/json/v1/1/filter.php?c=$category";
    Response response = await dio.get(url);

    if (response.statusCode == 200) {
      final data = response.data;

      if (data is Map<String, dynamic> && data.containsKey('meals')) {
        final List<dynamic> categoryMealsJson = data['meals'];

        return categoryMealsJson
            .map((jsonItem) => Meals.fromJson(jsonItem as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception('Unexpected response format');
      }
    } else {
      throw Exception('Failed to fetch Meals. Status: ${response.statusCode}');
    }
  }

  Future<List<MealsDetail>> fetchMeadDetail(String mId) async {
    String url = "https://www.themealdb.com/api/json/v1/1/lookup.php?i=$mId";
    Response response = await dio.get(url);
    if (response.statusCode == 200) {
      final data = response.data;

      if (data is Map<String, dynamic> && data.containsKey('meals')) {
        final List<dynamic> MealDetailJson = data['meals'];

        return MealDetailJson.map((jsonItem) =>
            MealsDetail.fromJson(jsonItem as Map<String, dynamic>)).toList();
      } else {
        throw Exception('Unexpected response format');
      }
    } else {
      throw Exception(
          'Failed to fetch Meals Details. Status: ${response.statusCode}');
    }
  }

  Future<List<SearchedMealsDetail>> searchMeadDetail(String query) async {
    String url = "https://www.themealdb.com/api/json/v1/1/search.php?s=$query";
    Response response = await dio.get(url);
    if (response.statusCode == 200) {
      final data = response.data;
      log(response.data.toString(), name: "Searchmeals");
      log("Api call done ", name: "API");

      if (data is Map<String, dynamic> && data.containsKey('meals')) {
        final List<dynamic> SearchMealJson = data['meals'];

        return SearchMealJson.map((jsonItem) =>
                SearchedMealsDetail.fromJson(jsonItem as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception('Unexpected response format');
      }
    } else {
      throw Exception(
          'Failed to fetch Meals Details. Status: ${response.statusCode}');
    }
  }
}
