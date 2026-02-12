import 'package:drinks_and_cocktails_mobile_app/modules/data/data_sources/categories_data_sources.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/data/repositories/category_detail_repo_imp.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/data/repositories/category_repo_imp.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/data/repositories/drinks_details_repo_imp.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/domain/usecase/category_detail_usecase.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/domain/usecase/category_usecase.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/domain/usecase/drinks_detail_usecase.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/get_x_state_mang/drinks_details_controller.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/get_x_state_mang/home_controller.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/payment_gateway/payment_controller.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/services/networks/api_client.dart';
import 'package:get/get.dart';

class ControllerBinding extends Bindings {

  
  
  @override
  void dependencies() {
       

 final client =  Get.put(ApiClient());
    final remote = CategoryRemoteDataSource(client);
    final repo = CategoryRepositoryImpl(remote);
    final usecase = GetCategories(repo);
    
     final detailsCategoriesrepo = CategoryDetailsRepositoryImpl(remote);
    final usecaseofdetailed = GetDetailsCategories(detailsCategoriesrepo);
    final drinkDetailsCategoriesrepo = DrinkRepositoryImpl(remote);


     final getDrinkDetailUseCase = GetDrinkDetailUseCase(drinkDetailsCategoriesrepo);
     
    Get.put(HomeController(usecase,usecaseofdetailed));
    
    Get.put(DrinkDetailController(getDrinkDetailUseCase));
  //  Get.put(PaymentController());

  
}
}