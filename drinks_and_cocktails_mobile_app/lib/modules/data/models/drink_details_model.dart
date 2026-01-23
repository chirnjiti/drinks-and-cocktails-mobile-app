// // data/models/drink_detail_model.dart



// import 'package:drinks_and_cocktails_mobile_app/modules/domain/entities/drink_details_entity.dart';

// class DrinkDetailModel extends DrinkDetailEntity {
//   DrinkDetailModel({
//     required super.id,
//     required super.name,
//     required super.category,
//     required super.alcoholic,
//     required super.glass,
//     required super.instructions,
//     required super.image,
//     required super.ingredients,
//   });

//   factory DrinkDetailModel.fromJson(Map<String, dynamic> json) {
//     List<IngredientEntity> list = [];

//     for (int i = 1; i <= 15; i++) {
//       final ing = json['strIngredient$i'];
//       final mea = json['strMeasure$i'];
//       if (ing != null && ing.toString().isNotEmpty) {
//         list.add(
//           IngredientEntity(
//             name: ing,
//             measure: mea ?? '',
//           ),
//         );
//       }
//     }

//     return DrinkDetailModel(
//       id: json['idDrink'],
//       name: json['strDrink'],
//       category: json['strCategory'] ?? '',
//       alcoholic: json['strAlcoholic'] ?? '',
//       glass: json['strGlass'] ?? '',
//       instructions: json['strInstructions'] ?? '',
//       image: json['strDrinkThumb'] ?? '',
//       ingredients: list,
//     );
//   }
// }
import 'package:hive/hive.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/domain/entities/drink_details_entity.dart';
  part 'drink_details_model.g.dart';


@HiveType(typeId: 4)
class DrinkDetailModel extends DrinkDetailEntity {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String category;

  @HiveField(3)
  final String alcoholic;

  @HiveField(4)
  final String glass;

  @HiveField(5)
  final String instructions;

  @HiveField(6)
  final String image;

  @HiveField(7)
  final List<IngredientModel> ingredients;

  DrinkDetailModel({
    required this.id,
    required this.name,
    required this.category,
    required this.alcoholic,
    required this.glass,
    required this.instructions,
    required this.image,
    required this.ingredients,
  }) : super(
          id: id,
          name: name,
          category: category,
          alcoholic: alcoholic,
          glass: glass,
          instructions: instructions,
          image: image,
          ingredients: ingredients,
        );

  factory DrinkDetailModel.fromJson(Map<String, dynamic> json) {
    final List<IngredientModel> ingredientList = [];

    int index = 1;
    while (true) {
      final ingredient = json['strIngredient$index'];
      final measure = json['strMeasure$index'];

      if (ingredient == null || ingredient.toString().trim().isEmpty) {
        break; 
      }

      ingredientList.add(
        IngredientModel(
          name: ingredient,
          measure: measure ?? '',
        ),
      );

      index++;
    }

    return DrinkDetailModel(
      id: json['idDrink'],
      name: json['strDrink'] ?? '',
      category: json['strCategory'] ?? '',
      alcoholic: json['strAlcoholic'] ?? '',
      glass: json['strGlass'] ?? '',
      instructions: json['strInstructions'] ?? '',
      image: json['strDrinkThumb'] ?? '',
      ingredients: ingredientList,
    );
  }
}

@HiveType(typeId: 3)
class IngredientModel extends IngredientEntity {
  @HiveField(0)
  final String name;

  @HiveField(1)
  final String measure;

  IngredientModel({
    required this.name,
    required this.measure,
  }) : super(name: name, measure: measure);

  factory IngredientModel.fromEntity(IngredientEntity entity) {
    return IngredientModel(
      name: entity.name,
      measure: entity.measure,
    );
  }
}
