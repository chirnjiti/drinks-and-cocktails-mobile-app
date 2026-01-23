

import 'package:drinks_and_cocktails_mobile_app/modules/domain/entities/category_entity.dart';
import 'package:hive/hive.dart';
  part 'category_model.g.dart';

@HiveType(typeId: 1)
class CategoryModel extends CategoryEntity {

  @HiveField(0)
  final String name;

  CategoryModel({required this.name}) : super(name: name);

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      name: json['strCategory'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'strCategory': name,
    };
  }
}
