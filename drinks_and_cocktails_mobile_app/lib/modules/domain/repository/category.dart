
import 'package:drinks_and_cocktails_mobile_app/modules/domain/entities/category.dart';

abstract class CategoryRepository {
  Future<List<CategoryEntity>> getCategories();
}
