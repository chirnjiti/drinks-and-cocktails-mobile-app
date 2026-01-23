

import 'package:drinks_and_cocktails_mobile_app/modules/domain/entities/category_detail_entity.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/domain/entities/category_entity.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/domain/usecase/category_detail_usecase.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/domain/usecase/category_usecase.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class HomeController extends GetxController {
  final GetCategories getCategories;
  final GetDetailsCategories getDetailsCategories;

  HomeController(this.getCategories, this.getDetailsCategories);

  var categories = <CategoryEntity>[].obs;
  var selectedCategory = ''.obs;
  var drinks = <CategoryDetailsEntity>[].obs;
  var loading = false.obs;

  @override
  void onInit() {
    fetchCategories();
    super.onInit();
  }

  void fetchCategories() async {
    categories.value = await getCategories();
    if (categories.isNotEmpty) {
      selectedCategory.value = categories.first.name;
       fetchDrinks(categories.first.name);
    }
  }

  void fetchDrinks(String category) async {
    loading.value = true;
    selectedCategory.value = category;
    drinks.value = await getDetailsCategories(category);
    loading.value = false;
  }
}

