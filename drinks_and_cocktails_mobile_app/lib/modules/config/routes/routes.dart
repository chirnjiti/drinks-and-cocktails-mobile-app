// routes.dart
import 'package:drinks_and_cocktails_mobile_app/modules/config/theme/theme_controller.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/features/screens/drinks_details.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/features/screens/home_screen.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/features/screens/splash.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/method_channel/method_channel.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';


class AppRoutes {
  static const splash = '/splash';
  static const home = '/home';
  static const drinkDetails = '/drink-details';

//--------------------------------------get_x_routing-----------------------------------//
// static final routes = [
//     GetPage(name: splash, page: () => const SplashScreen()),
//      GetPage(name: home, page: () =>  HomePage()),
//    GetPage(
//       name: drinkDetails,
//       page: () {
//         final id = Get.arguments as String;
//         return DrinkDetailPage(id: id);
//       },
      
//     ),
//   


//--------------------------------------Go router--------------------------------------------------------

static final GoRouter router=GoRouter(

    initialLocation: splash, routes: [

  GoRoute(
        path: splash,
        
          builder: (context, state) => BatteryPage(),
        ),
      //   builder: (context, state) => const SplashScreen(),
      // ),
 GoRoute(path: home,builder: (context, state) => HomePage(),),
 GoRoute(path: drinkDetails,builder: (context, state) => DrinkDetailPage(id:    state.extra as String  ),)
]
);

}
