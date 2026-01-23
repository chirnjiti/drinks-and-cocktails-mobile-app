


import 'package:drinks_and_cocktails_mobile_app/modules/domain/entities/category_detail_entity.dart';

abstract class CategoryDetailsRepository {
  Future<List<CategoryDetailsEntity>>getCategoriesDetails(String type);


}
