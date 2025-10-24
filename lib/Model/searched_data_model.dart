class SearchedDataModel {
  List<SearchedMealsDetail>? meals;

  SearchedDataModel({this.meals});

  factory SearchedDataModel.fromJson(Map<String, dynamic> json) {
    return SearchedDataModel(
      meals: json['meals'] != null
          ? List<SearchedMealsDetail>.from(
              json['meals'].map((item) => SearchedMealsDetail.fromJson(item)))
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (meals != null)
        'meals': meals!.map((item) => item.toJson()).toList(),
    };
  }
}

class SearchedMealsDetail {
  String? idMeal;
  String? strMeal;
  String? strMealThumb;
  String? strCategory;

  SearchedMealsDetail(
      {this.idMeal,
      this.strMeal,
      this.strMealThumb,
      this.strCategory});

   factory SearchedMealsDetail.fromJson(Map<String, dynamic> json) {
    return SearchedMealsDetail(
      idMeal :json['idMeal'],
      strMeal : json['strMeal'],
      strMealThumb : json['strMealThumb'],
      strCategory: json['strCategory']
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['idMeal'] = idMeal;
    data['strMeal'] = strMeal;
    data['strMealThumb'] = strMealThumb;
    data['strCategory'] =strCategory;
    return data;
  }
}




