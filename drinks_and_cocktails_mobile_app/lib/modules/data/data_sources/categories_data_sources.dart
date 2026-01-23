



import 'package:drinks_and_cocktails_mobile_app/modules/data/models/category_detail_model.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/data/models/category_model.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/data/models/drink_details_model.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/services/networks/api_client.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/services/networks/constants.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/services/util/connectivity.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/services/util/hive%20_database.dart';

class CategoryRemoteDataSource {
  final ApiClient client;
  CategoryRemoteDataSource(this.client);

  // Future<List<CategoryModel>> getCategories() async {
  //   final json = await client.getRequest(AppConstants.listCategoryEndPoint);

  //   return (json['drinks'] as List)
  //       .map((e) => CategoryModel.fromJson(e))
  //       .toList();
  // }
  Future<List<CategoryModel>> getCategories() async {
  final isOnline = await NetworkInfo.isConnected();

  if (isOnline) {
    // fetch from api
    final json = await client.getRequest(
      AppConstants.listCategoryEndPoint,
    );

    final categories = (json['drinks'] as List)
        .map((e) => CategoryModel.fromJson(e))
        .toList();

    // save in hive
    await HiveService.saveCategories(categories);

    return categories;
  } else {
    //Fetch
    return HiveService.getCategories();
  }
}


  Future<List<CategoryDetailsModel>> getCategoriesDetails(String type) async {
      final isOnline = await NetworkInfo.isConnected();
 if (isOnline) {
    final json = await client.getRequest(
      "${AppConstants.drinksEndPoint}$type",
    );

       final categoriesDetails=  (json['drinks'] as List)
        .map((e) => CategoryDetailsModel.fromJson(e))
        .toList();

           // save in hive
    await HiveService.saveCategoriesDetails(categoriesDetails);

    return categoriesDetails;
 }else{
      return HiveService.getCategoriesDetails();

 }
  }

  // Future<DrinkDetailModel> getDrinkDetail(String id) async {
  //   final json = await client.getRequest(
  //     "${AppConstants.drinksDetailsEndPoint}$id",
  //   );

  //   if (json['drinks'] == null) {
  //     throw Exception("No data found");
  //   }

  //   return DrinkDetailModel.fromJson(json['drinks'][0]);
  // }


   Future<DrinkDetailModel> getDrinkDetail(String id) async {
  final isOnline = await NetworkInfo.isConnected();

  if (isOnline) {
    final json = await client.getRequest(
      "${AppConstants.drinksDetailsEndPoint}$id",
    );

    if (json['drinks'] == null || json['drinks'].isEmpty) {
      throw Exception("No data found");
    }

    final model = DrinkDetailModel.fromJson(json['drinks'][0]);

    await HiveService.saveDrinkDetail(model);

    return model;
  }

  final cachedData = HiveService.getDrinkDetail(id);

  if (cachedData != null) {
    return cachedData;
  }

  throw Exception("No internet & no cached data available");
}

}
