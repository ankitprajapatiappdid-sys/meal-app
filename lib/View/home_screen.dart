import 'dart:developer';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:meal_app_get/Controller/api_controller.dart';
import 'package:meal_app_get/View/Cat_meals.dart';
import 'package:meal_app_get/View/search_page.dart';
import 'package:shimmer/shimmer.dart';
import '../Controller/auth_controller.dart';
import 'custom_dialog.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiController apiController = Get.put(ApiController());

  @override
  void initState() {
    super.initState();
    apiController.fetchCategory();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Meal App"),
        actions: [
          IconButton(
            onPressed: () {
              customDialog(context);
            },
            icon: const Icon(Icons.logout),
          )
        ],
      ),
      body: Obx(() {
        if (apiController.isLoading.value) {
          return Padding(
            padding: const EdgeInsets.all(15),
            child: Shimmer.fromColors(
              baseColor: Colors.grey.shade300,
              highlightColor: Colors.white,
              child: GridView.builder(
                itemCount: 8,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 8.0,
                  mainAxisSpacing: 8.0,
                ),
                itemBuilder: (context, index) => Container(
                  color: Colors.white,
                ),
              ),
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: () async {
            apiController.isLoading(true);
            apiController.fetchCategory();
          } ,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                children: [
                  const SizedBox(height: 10),
                  GestureDetector(
                    onTap: () => Get.to(() => const SearchPage()),
                    child: Container(
                      width: double.infinity,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(width: 2, color: Colors.black),
                        borderRadius:
                        const BorderRadius.all(Radius.circular(20)),
                      ),
                      child: const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 15),
                        child: Row(
                          children: [
                            Icon(Icons.search),
                            SizedBox(width: 10),
                            Text("Search Meal..."),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  GridBuilderWidget(apiController: apiController,isShimmer: true,),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}

class GridBuilderWidget extends StatelessWidget {
  final ApiController apiController;
  final bool isShimmer;
  const GridBuilderWidget({
    super.key,
    required this.apiController,
    required this.isShimmer
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: apiController.categoryList.length,
      padding: const EdgeInsets.all(10),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 8.0,
        mainAxisSpacing: 8.0,
        childAspectRatio: 1.0,
      ),
      itemBuilder: (BuildContext context, int index) {
        final category = apiController.categoryList[index];
        return GestureDetector(
          onTap: () {
            apiController.categoryMealList.clear();
            log("${category.strCategory}", name: "Category Selected");
            Get.to(() => CatMeals(categoryName: category.strCategory ?? ""));
          },
          child: Card(
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (category.strCategoryThumb != null)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      category.strCategoryThumb!,
                      height: 100,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.broken_image, size: 50),
                    ),
                  ),
                const SizedBox(height: 8),
                Text(
                  category.strCategory ?? "No name",
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}



