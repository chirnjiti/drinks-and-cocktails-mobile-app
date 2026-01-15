

import 'package:drinks_and_cocktails_mobile_app/modules/data/data_sources/categories_api.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/domain/entities/category_deltails.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/domain/repository/category_details.dart';

class CategoryDetailsRepositoryImpl implements CategoryDetailsRepository {
  final CategoryRemoteDataSource dataSource;
  CategoryDetailsRepositoryImpl(this.dataSource);



  @override
  Future<List<CategoryDetailsEntity>> getCategoriesDetails(String type) {
    try {
        return dataSource.getCategoriesDetails(type);

      } catch (e) {
      throw Exception("Repository error: $e");
    }
  }

 
}
