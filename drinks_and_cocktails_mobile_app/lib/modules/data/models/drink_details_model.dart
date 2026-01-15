// data/models/drink_detail_model.dart
import 'package:drinks_and_cocktails_mobile_app/modules/domain/entities/drink_details.dart';


class DrinkDetailModel extends DrinkDetailEntity {
  DrinkDetailModel({
    required super.id,
    required super.name,
    required super.category,
    required super.alcoholic,
    required super.glass,
    required super.instructions,
    required super.image,
    required super.ingredients,
  });

  factory DrinkDetailModel.fromJson(Map<String, dynamic> json) {
    List<IngredientEntity> list = [];

    for (int i = 1; i <= 15; i++) {
      final ing = json['strIngredient$i'];
      final mea = json['strMeasure$i'];
      if (ing != null && ing.toString().isNotEmpty) {
        list.add(
          IngredientEntity(
            name: ing,
            measure: mea ?? '',
          ),
        );
      }
    }

    return DrinkDetailModel(
      id: json['idDrink'],
      name: json['strDrink'],
      category: json['strCategory'] ?? '',
      alcoholic: json['strAlcoholic'] ?? '',
      glass: json['strGlass'] ?? '',
      instructions: json['strInstructions'] ?? '',
      image: json['strDrinkThumb'] ?? '',
      ingredients: list,
    );
  }
}
