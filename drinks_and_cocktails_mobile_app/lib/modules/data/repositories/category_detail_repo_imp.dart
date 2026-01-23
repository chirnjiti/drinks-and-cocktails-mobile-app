

import 'package:drinks_and_cocktails_mobile_app/modules/data/data_sources/categories_data_sources.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/domain/entities/category_detail_entity.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/domain/repository/category_detail_repo.dart';


class CategoryDetailsRepositoryImpl extends CategoryDetailsRepository {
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
