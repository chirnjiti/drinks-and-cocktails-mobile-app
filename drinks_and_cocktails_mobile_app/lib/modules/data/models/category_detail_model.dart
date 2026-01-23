
import 'package:drinks_and_cocktails_mobile_app/modules/domain/entities/category_detail_entity.dart';
import 'package:hive/hive.dart';


import 'package:hive/hive.dart';

part 'category_detail_model.g.dart';

@HiveType(typeId: 2)
class CategoryDetailsModel extends CategoryDetailsEntity {

  @HiveField(0)
  final String strDrink;

  @HiveField(1)
  final String strDrinkThumb;

  @HiveField(2)
  final String idDrink;

  CategoryDetailsModel({
    required this.strDrink,
    required this.strDrinkThumb,
    required this.idDrink,
  }) : super(
          strDrink: strDrink,
          strDrinkThumb: strDrinkThumb,
          idDrink: idDrink,
        );

  factory CategoryDetailsModel.fromJson(Map<String, dynamic> json) {
    return CategoryDetailsModel(
      strDrink: json['strDrink'] ?? '',
      strDrinkThumb: json['strDrinkThumb'] ?? '',
      idDrink: json['idDrink']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'strDrink': strDrink,
      'strDrinkThumb': strDrinkThumb,
      'idDrink': idDrink,
    };
  }
}
