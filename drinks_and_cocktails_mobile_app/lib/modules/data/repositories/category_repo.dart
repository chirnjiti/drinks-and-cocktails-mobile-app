

import 'package:drinks_and_cocktails_mobile_app/modules/data/data_sources/categories_api.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/domain/entities/category.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/domain/repository/category.dart';

class CategoryRepositoryImpl implements CategoryRepository {
  final CategoryRemoteDataSource dataSource;
  CategoryRepositoryImpl(this.dataSource);

  @override
  Future<List<CategoryEntity>> getCategories() {
  try {
          return dataSource.getCategories();

    } catch (e) {
      throw Exception("Repository error: $e");
    }
  }
}
