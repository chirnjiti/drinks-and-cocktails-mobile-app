// domain/entities/drink_detail_entity.dart
class DrinkDetailEntity {
  final String id;
  final String name;
  final String category;
  final String alcoholic;
  final String glass;
  final String instructions;
  final String image;
  final List<IngredientEntity> ingredients;

  DrinkDetailEntity({
    required this.id,
    required this.name,
    required this.category,
    required this.alcoholic,
    required this.glass,
    required this.instructions,
    required this.image,
    required this.ingredients,
  });
}

class IngredientEntity {
  final String name;
  final String measure;

  IngredientEntity({required this.name, required this.measure});
}
