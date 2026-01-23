

import 'package:drinks_and_cocktails_mobile_app/modules/data/data_sources/categories_data_sources.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/domain/entities/category_entity.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/domain/repository/category_repo.dart';


class CategoryRepositoryImpl extends CategoryRepository {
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
