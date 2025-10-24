import 'dart:developer';

import 'package:get/get.dart';

import '../Model/categories_model.dart';
import '../Model/category_meal_model.dart';
import '../Model/meal_detailed_model.dart';
import '../Model/searched_data_model.dart';
import '../Services/api_services.dart';

class ApiController extends GetxController{
  final ApiServices _apiServices = ApiServices();
  var categoryList= <Category>[].obs;
  var searchedMealList= <SearchedMealsDetail>[].obs;
  var categoryMealList= <Meals>[].obs;
  var mealDetailList = <MealsDetail>[].obs;
  var isLoading = true.obs;
  var isExpanded =false.obs;


  @override
  void onInit() {
    fetchSearchedMeal("");


    super.onInit();
  }


  void fetchCategory() async {
    var category =await _apiServices.fetchCategories();
    if(category.isNotEmpty){
      isLoading.value=false;
      categoryList.value=category;
    }
  }

  void fetchSearchedMeal(String search) async {
    isLoading(true);
    searchedMealList.clear();
    var searchedList =await _apiServices.searchMeadDetail(search);
    // log(searchedList.length.toString());
    if(searchedList.isNotEmpty){
      isLoading(false);
      searchedMealList(searchedList);
    }
    update();
  }

  void fetchCatMeals(String mName)async{
    var catMealsList= await _apiServices.fetchCategoryMeals(mName);
    if(catMealsList.isNotEmpty){
      isLoading(false);
      categoryMealList.value= catMealsList;

    }
  }

  void fetchMealDetails(String mId)async{

    var mealDetails= await _apiServices.fetchMeadDetail(mId);
    if(mealDetails.isNotEmpty){
      isLoading(false);
      mealDetailList.value=mealDetails;
    }
  }
}