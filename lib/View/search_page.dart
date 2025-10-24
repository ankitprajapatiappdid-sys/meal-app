import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import '../Controller/api_controller.dart';
import 'meal_detail_page.dart';


class SearchPage extends StatefulWidget {
  const SearchPage({super.key});


  @override
  State<SearchPage> createState() => _SearchPageState();
}


class _SearchPageState extends State<SearchPage> {
  final apiController = Get.find<ApiController>();
  final TextEditingController _textEditingController = TextEditingController();

  @override
  void initState() {
    super.initState();
    log(apiController.searchedMealList.length.toString(),
        name: "Initial Searched List");
  }

  @override
  void dispose() {
    _textEditingController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
        appBar: AppBar(
          elevation: 0,
          backgroundColor: theme.colorScheme.surface,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black87),
            onPressed: () => Get.back(),
          ),
          title: Text(
            'Search Meals',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          centerTitle: true,
        ),
      body: Column(
        children: [
      Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: TextField(
        controller: _textEditingController,
        decoration: InputDecoration(
          hintText: "Search your favorite meal...",
          prefixIcon: const Icon(Icons.search_rounded, color: Colors.grey),
          filled: true,
          fillColor: Colors.grey.shade100,
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: const BorderSide(width: 2),
          ),
        ),
        onChanged: (value) {
          Future.delayed(const Duration(milliseconds: 300), () {
            if (value.isNotEmpty) {
              apiController.fetchSearchedMeal(value);
            }
          });
        },
      ),
    ),

          const SizedBox(height: 16),
          Expanded(
            child: Obx(() {
              if (apiController.searchedMealList.isEmpty) {
                return ListView.builder(
                  itemCount: 9,
                  itemBuilder: (_, __) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
                    child: Card(
                      child: ListTile(
                        leading: Shimmer.fromColors(
                            baseColor: Colors.grey.shade300,
                            highlightColor: Colors.grey.shade100,
                            child: CircleAvatar(backgroundColor: Colors.grey.shade300)),
                        title: Shimmer.fromColors(
                          baseColor: Colors.grey.shade300,
                          highlightColor: Colors.grey.shade100,
                          child: Container(
                            height: 12,
                            color: Colors.grey.shade300,
                          ),
                        ),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 15),
                      ),
                    ),
                  ),
                );
              } else if (apiController.searchedMealList.isEmpty) {
                return const Center(
                  child: Text(
                    "No meals found.",
                    style: TextStyle(fontSize: 16),
                  ),
                );
              } else {
                return ListView.builder(
                  itemCount: apiController.searchedMealList.length,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemBuilder: (context, index) {
                    final meal = apiController.searchedMealList[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () {
                          apiController.isLoading(true);
                          apiController.mealDetailList.clear();
                          apiController.isExpanded(false);
                          Get.to(() => MealDetailPage(
                            mId: meal.idMeal ?? '',
                            mName: meal.strMeal ?? '',
                          ));
                        },
                        child: Card(
                          elevation: 1,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            leading: ClipRRect(
                              borderRadius: BorderRadius.circular(30),
                              child: Image.network(
                                meal.strMealThumb ?? '',
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                const Icon(Icons.fastfood),
                              ),
                            ),
                            title: Text(
                              meal.strMeal ?? '',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            subtitle: Text(meal.strCategory ?? ""),
                            trailing: Icon(
                              Icons.arrow_forward_ios_rounded,
                              size: 16,
                              color: Colors.grey.shade500,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                );
              }
            }),
          ),
        ],
      ),
    );
  }
}

