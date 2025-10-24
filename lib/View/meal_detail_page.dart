import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../Controller/api_controller.dart';
import '../Controller/share_controller.dart';
import '../Services/Share_services.dart';

class MealDetailPage extends StatefulWidget {
  String mId;
  String mName;
  MealDetailPage({required this.mId,required this.mName ,super.key});

  @override
  State<MealDetailPage> createState() => _MealDetailPageState();
}

class _MealDetailPageState extends State<MealDetailPage> {
  final ShareController shareController= Get.put(ShareController());
  final apiController =Get.find<ApiController>();

  late String strInstructions;
  late String strMeal;
  late String strYoutube;
  late String strMealThumb;
  late dynamic mealList;

  Future<void> _launchURL(String Url) async {
    final Uri url = Uri.parse(Url);
    if (Url.isNotEmpty) {
      if (!await launchUrl(url)) {
        throw 'Could not launch $url';
      }
    }
  }





  @override
  void initState() {
    super.initState();
    apiController.fetchMealDetails(widget.mId);
    mealList= apiController.mealDetailList;
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.arrow_back_ios)),
          title: Text(widget.mName),
          actions: [
            IconButton(
                onPressed: () {
                  shareController.shareDetails(
                      strInstructions,
                      strMeal,
                      strYoutube,
                      strMealThumb
                  );
                },
                icon: Icon(Icons.share))
          ],
        ),
        body: Obx(() {

              if(apiController.isLoading.value){
                return _buildShimmerList();
              }
              else{ return RefreshIndicator(
            onRefresh: () async {
              apiController.isLoading(true);
              apiController.fetchMealDetails(widget.mId);
            },
            child: ListView.builder(
                itemCount: mealList.length,
                itemBuilder: (context, index) {
                  var meal = mealList[index];
                  strInstructions = "${meal?.strInstructions}";
                  strMeal="${meal?.strMeal}";
                  strYoutube="${meal?.strYoutube}";
                  strMealThumb="${meal?.strMealThumb}";
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Get.to(ImageWidget(img: '${meal?.strMealThumb}',));
                          },
                          child: Image.network(
                            "${meal?.strMealThumb}",
                            fit: BoxFit.contain,
                          ),
                        ),

                        SizedBox(
                          height: 15,
                        ),
                        Text("Category : ${meal?.strCategory}",
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        Text("Area : ${meal?.strArea}",
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        SizedBox(
                          height: 15,
                        ),
                        Table(
                          border: TableBorder.all(width: 1),
                          children: [
                            TableRow(
                              children: [
                                TableCell(
                                    child: Center(
                                      child: Text(
                                        "Ingredient",
                                        style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold),
                                      ),
                                    )),
                                TableCell(
                                    child: Center(
                                      child: Text(
                                        "Measure",
                                        style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold),
                                      ),
                                    ))
                              ],
                            ),
                            if (meal!.strIngredient1.toString().isNotEmpty)
                              TableRow(
                                children: [
                                  MyTableCell(
                                      meal:
                                      meal!.strIngredient1.toString()),
                                  MyTableCell(
                                      meal: meal!.strMeasure1.toString()),
                                ],
                              ),
                            if (meal!.strIngredient2.toString().isNotEmpty)
                              TableRow(
                                children: [
                                  MyTableCell(
                                      meal:
                                      meal!.strIngredient2.toString()),
                                  MyTableCell(
                                      meal: meal!.strMeasure2.toString())
                                ],
                              ),
                            if (meal!.strIngredient3.toString().isNotEmpty)
                              TableRow(children: [
                                MyTableCell(
                                    meal: meal!.strIngredient3.toString()),
                                MyTableCell(
                                    meal: meal!.strMeasure3.toString())
                              ]),
                            if (meal!.strIngredient4.toString().isNotEmpty)
                              TableRow(
                                children: [
                                  MyTableCell(
                                      meal:
                                      meal!.strIngredient4.toString()),
                                  MyTableCell(
                                      meal: meal!.strMeasure4.toString())
                                ],
                              ),
                            if (meal!.strIngredient5.toString().isNotEmpty)
                              TableRow(
                                children: [
                                  MyTableCell(
                                      meal:
                                      meal!.strIngredient5.toString()),
                                  MyTableCell(
                                      meal: meal!.strMeasure5.toString())
                                ],
                              ),
                            if (meal!.strIngredient6.toString().isNotEmpty)
                              TableRow(
                                children: [
                                  MyTableCell(
                                      meal:
                                      meal!.strIngredient6.toString()),
                                  MyTableCell(
                                      meal: meal!.strMeasure6.toString())
                                ],
                              ),
                            if (meal!.strIngredient7.toString().isNotEmpty)
                              TableRow(
                                children: [
                                  MyTableCell(
                                      meal:
                                      meal!.strIngredient7.toString()),
                                  MyTableCell(
                                      meal: meal!.strMeasure7.toString())
                                ],
                              ),
                            if (meal!.strIngredient8.toString().isNotEmpty)
                              TableRow(
                                children: [
                                  MyTableCell(
                                      meal:
                                      meal!.strIngredient8.toString()),
                                  MyTableCell(
                                      meal: meal!.strMeasure8.toString())
                                ],
                              ),
                            if (meal!.strIngredient9.toString().isNotEmpty)
                              TableRow(
                                children: [
                                  MyTableCell(
                                      meal:
                                      meal!.strIngredient9.toString()),
                                  MyTableCell(
                                      meal: meal!.strMeasure9.toString())
                                ],
                              ),
                            if (meal!.strIngredient10.toString().isNotEmpty)
                              TableRow(
                                children: [
                                  MyTableCell(
                                      meal:
                                      meal!.strIngredient10.toString()),
                                  MyTableCell(
                                      meal: meal!.strMeasure10.toString())
                                ],
                              ),
                          ],
                        ),
                        SizedBox(
                          height: 40,
                        ),
                        Text(
                          "Instructions :",
                          style: TextStyle(
                              fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                        GestureDetector(
                            onTap: () {
                              apiController.isExpanded.value = !apiController.isExpanded.value ;
                              setState(() {});
                            },
                            child: Text(
                              "${meal!.strInstructions}",
                              maxLines: apiController.isExpanded.value ? null : 3,
                            )),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 5.0, vertical: 10),
                          child: Row(
                            mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                            children: [
                              ElevatedButton(
                                  onPressed: () {
                                    _launchURL("${meal!.strYoutube}");
                                  },
                                  child: Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Youtube Url ",
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 18),
                                      ),
                                      Icon(
                                        Icons.link,
                                        size: 20,
                                      )
                                    ],
                                  )),
                              ElevatedButton(
                                  onPressed: () {
                                    _launchURL("${meal!.strSource}");
                                  },
                                  child: Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Source Url ",
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 18),
                                      ),
                                      Icon(
                                        Icons.link,
                                        size: 20,
                                      )
                                    ],
                                  ))
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }),
          );}

        }) );
  }

  Widget _buildShimmerList() {
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.grey.shade100,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 400,
                    width: double.infinity,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 15),
                  Container(height: 20, width: 150, color: Colors.white),
                  const SizedBox(height: 15),
                  Container(height: 20, width: 250, color: Colors.white),
                  const SizedBox(height: 15),
                  Container(height: 50, width: 400, color: Colors.white),
                  const SizedBox(height: 15),
                  Container(height: 50, width: 400, color: Colors.white),
                  const SizedBox(height: 15),
                  Container(height: 50, width: 400, color: Colors.white),
                  const SizedBox(height: 15),
                  Container(height: 50, width: 400, color: Colors.white),
                  const SizedBox(height: 15),
                  Container(height: 50, width: 400, color: Colors.white),

                ],
              ),
            ),
          ),
    );
  }
}




class MyTableCell extends StatelessWidget {
  const MyTableCell({
    super.key,
    required this.meal,
  });

  final String meal;

  @override
  Widget build(BuildContext context) {
    return TableCell(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Center(
              child: Text(
                meal,
                style: TextStyle(fontSize: 16),
              )),
        ));
  }
}


class ImageWidget extends StatefulWidget {
  String img;
  ImageWidget({required this.img,super.key});

  @override
  State<ImageWidget> createState() => _ImageWidgetState();
}

class _ImageWidgetState extends State<ImageWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Image"),
      ),
      body: Center(
        child: Image.network(
          widget.img,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}

