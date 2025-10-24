import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:meal_app_get/Controller/api_controller.dart';
import 'package:meal_app_get/View/meal_detail_page.dart';
import 'package:shimmer/shimmer.dart';

class CatMeals extends StatefulWidget {
  final String categoryName;
  const CatMeals({required this.categoryName, super.key});

  @override
  State<CatMeals> createState() => _CatMealsState();
}

class _CatMealsState extends State<CatMeals> {
  final apiController = Get.find<ApiController>();

  @override
  void initState() {
    super.initState();
    apiController.fetchCatMeals(widget.categoryName);
  }

  @override
  void dispose() {
    apiController.categoryMealList.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            log("CatMeal List cleared", name: "catMeal");
            apiController.categoryMealList.clear();
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back_ios),
        ),
        surfaceTintColor: Colors.white,
        title: const Text(
          "Meals List",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
        ),
      ),
      body: Obx(() {
        if (apiController.categoryMealList.isEmpty) {
          log(apiController.isLoading.value.toString(),name: "CatMeal_IsLoading");
          return Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.white,
            child: ListView.builder(
              itemCount: 9,
              itemBuilder: (_, __) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
                child: Card(

                  child: ListTile(
                    leading: CircleAvatar(backgroundColor: Colors.grey.shade400),
                    title: Container(
                      height: 12,
                      color: Colors.grey.shade400,
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 15),
                  ),
                ),
              ),
            ),
          );
        } else {
          return RefreshIndicator(
            onRefresh: () async {
              apiController.isLoading(true);
              apiController.fetchCatMeals(widget.categoryName);
            },
            child: MealCatList(apiController: apiController),
          );
        }
      }),
    );
  }
}

class MealCatList extends StatelessWidget {
  final ApiController apiController;
  const MealCatList({super.key, required this.apiController});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: apiController.categoryMealList.length,
      itemBuilder: (context, index) {
        final meal = apiController.categoryMealList[index];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
          child: Card(
            elevation: 2,
            child: ListTile(
              onTap: () {
                apiController.isLoading(true);
                apiController.mealDetailList.clear();
                apiController.isExpanded(false);
                Get.to(() => MealDetailPage(
                  mId: meal.idMeal ?? '',
                  mName: meal.strMeal ?? '',
                ));
              },
              leading: CircleAvatar(
                backgroundImage: NetworkImage(meal.strMealThumb ?? ''),
              ),
              title: Text(meal.strMeal ?? ''),
              trailing: const Icon(Icons.arrow_forward_ios, size: 15),
            ),
          ),
        );
      },
    );
  }
}
