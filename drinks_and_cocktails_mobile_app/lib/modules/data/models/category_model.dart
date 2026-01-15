
import 'package:drinks_and_cocktails_mobile_app/modules/domain/entities/category.dart';

class CategoryModel extends CategoryEntity {
  CategoryModel({required super.name});
  factory CategoryModel.fromJson(Map<String,dynamic> json){
    return CategoryModel(name: json['strCategory']);
  }
}
