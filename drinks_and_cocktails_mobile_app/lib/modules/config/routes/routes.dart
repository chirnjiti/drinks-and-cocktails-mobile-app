// routes.dart
import 'package:drinks_and_cocktails_mobile_app/modules/presentations/screens/drinks_details.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/presentations/screens/home_screen.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/presentations/screens/splash.dart';
import 'package:get/get.dart';


class AppRoutes {
  static const splash = '/splash';
  static const home = '/home';
  static const drinkDetails = '/drink-details';

  static final routes = [
    GetPage(name: splash, page: () => const SplashScreen()),
     GetPage(name: home, page: () =>  HomePage()),
   GetPage(
      name: drinkDetails,
      page: () {
        final id = Get.arguments as String;
        return DrinkDetailPage(id: id);
      },
    ),
  ];
}
