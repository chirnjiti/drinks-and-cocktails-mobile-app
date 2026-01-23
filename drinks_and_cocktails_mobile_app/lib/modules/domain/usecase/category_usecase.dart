


import 'package:drinks_and_cocktails_mobile_app/modules/domain/entities/category_entity.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/domain/repository/category_repo.dart';

class GetCategories {
  final CategoryRepository repo;
  GetCategories(this.repo);
  Future<List<CategoryEntity>> call() => repo.getCategories();
}
