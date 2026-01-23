import 'package:drinks_and_cocktails_mobile_app/modules/data/models/category_detail_model.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/data/models/category_model.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/data/models/drink_details_model.dart';
import 'package:hive/hive.dart';

class HiveService {
  static final categoryBox = Hive.box<CategoryModel>('categoryBox');
    static final categoryDetailsBox = Hive.box<CategoryDetailsModel>('categoryDetailBox');

    static final drinkDetailsBox = Hive.box<DrinkDetailModel>('categoryDetailBox');

  static Future<void> saveCategories(List<CategoryModel> list) async {
    await categoryBox.clear();
    await categoryBox.addAll(list);
  }

  static List<CategoryModel> getCategories() {
    return categoryBox.values.toList();
  }

    static Future<void> saveCategoriesDetails(List<CategoryDetailsModel> list) async {
    await categoryDetailsBox.clear();
    await categoryDetailsBox.addAll(list);
  }

  static List<CategoryDetailsModel> getCategoriesDetails() {
    return categoryDetailsBox.values.toList();
  }

  static Future<void> saveDrinkDetail(DrinkDetailModel model) async {
    await drinkDetailsBox.put(model.id, model);
  }

  static DrinkDetailModel? getDrinkDetail(String id) {
    return drinkDetailsBox.get(id);
  }
  
}
