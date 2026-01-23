

import 'package:drinks_and_cocktails_mobile_app/modules/domain/entities/category_detail_entity.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/domain/repository/category_detail_repo.dart';

class GetDetailsCategories {
  final CategoryDetailsRepository repo;
  GetDetailsCategories(this.repo);
  Future <List<CategoryDetailsEntity>> call(String type) {
    return repo.getCategoriesDetails(type);
  }

}
