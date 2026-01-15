import 'package:drinks_and_cocktails_mobile_app/modules/data/data_sources/categories_api.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/data/repositories/category_details.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/data/repositories/category_repo.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/data/repositories/drinks_details_repo.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/domain/usecase/category_details.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/domain/usecase/category_usecase.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/domain/usecase/drinks_details.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/presentations/get_x_state/drinks_details_controller.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/presentations/get_x_state/home_controller.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/services/networks/api_client.dart';
import 'package:get/get.dart';

class ControllerBinding extends Bindings {

 
  
  @override
  void dependencies() {
      final client = ApiClient();
    final remote = CategoryRemoteDataSource(client);
    final repo = CategoryRepositoryImpl(remote);
    final usecase = GetCategories(repo);
    
     final detailsCategoriesrepo = CategoryDetailsRepositoryImpl(remote);
    final usecaseofdetailed = GetDetailsCategories(detailsCategoriesrepo);
    final drinkDetailsCategoriesrepo = DrinkRepositoryImpl(remote);


     final getDrinkDetailUseCase = GetDrinkDetailUseCase(drinkDetailsCategoriesrepo);
     
    Get.put(HomeController(usecase,usecaseofdetailed));
    Get.put(DrinkDetailController(getDrinkDetailUseCase));

  
}
}