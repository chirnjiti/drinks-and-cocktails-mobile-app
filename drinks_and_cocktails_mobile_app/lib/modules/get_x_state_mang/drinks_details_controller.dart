// lib/presentation/controllers/drink_detail_controller.dart

import 'package:drinks_and_cocktails_mobile_app/modules/domain/entities/drink_details_entity.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/domain/usecase/drinks_detail_usecase.dart';
import 'package:get/get.dart';
class DrinkDetailController extends GetxController {
  final GetDrinkDetailUseCase usecase;
  DrinkDetailController(this.usecase);

  var loading = false.obs;
  var error = "".obs;
  var drink = Rxn<DrinkDetailEntity>();

  void fetchDetail(String id,   ) async {
    try {
      loading.value = true;
      error.value = "";
      drink.value = await usecase(id);
    } catch (e) {
      error.value = e.toString();
    } finally {
      loading.value = false;
    }
  }
  
}
