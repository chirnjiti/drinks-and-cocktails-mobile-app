import 'package:drinks_and_cocktails_mobile_app/modules/domain/entities/category_deltails.dart';

class CategoryDetailsModel extends CategoryDetailsEntity {
  CategoryDetailsModel({required super.strDrink,required super.strDrinkThumb  ,required super.idDrink});
  factory CategoryDetailsModel.fromJson(Map<String,dynamic> json){
    return CategoryDetailsModel(strDrink: json['strDrink'], strDrinkThumb:  json['strDrinkThumb'], idDrink:  json['idDrink']);
  }
}

