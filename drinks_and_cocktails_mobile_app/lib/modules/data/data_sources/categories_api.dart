import 'package:drinks_and_cocktails_mobile_app/modules/data/models/category_details.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/data/models/drink_details_model.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/services/networks/api_client.dart';

import '../models/category_model.dart';

class CategoryRemoteDataSource {
  final ApiClient client;
    CategoryRemoteDataSource(this.client);

  Future<List<CategoryModel>>  getCategories () async {
    final json = await client.get("list.php?c=list");
    return (json['drinks'] as List)
        .map((e)=>CategoryModel.fromJson(e))
        .toList();
  }

   Future<List<CategoryDetailsModel>>  getCategoriesDetails(String type) async {
    final json = await client.get("filter.php?c=$type");
    return (json['drinks'] as List)
        .map((e)=>CategoryDetailsModel.fromJson(e))
        .toList();
  }
  
  Future<DrinkDetailModel> getDrinkDetail(String id) async {
    try {
      final res = await client.get("lookup.php?i=$id");
      if (res['drinks'] == null) throw Exception("No data found");
      return DrinkDetailModel.fromJson(res['drinks'][0]);
    } catch (e) {
      throw Exception("Api error: $e");
    }
  }

}
