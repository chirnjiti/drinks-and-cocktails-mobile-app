import 'package:drinks_and_cocktails_mobile_app/modules/config/routes/routes.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/config/theme/theme.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/presentations/get_x_state/binding.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/presentations/screens/home_screen.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/presentations/screens/splash.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    // In Getx Use GetMaterialApp instead of MaterialApp for using getx properties
    return GetMaterialApp(
      initialBinding: ControllerBinding(),

      debugShowCheckedModeBanner: false,
    
     theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
   
  initialRoute: AppRoutes.splash,
  getPages: AppRoutes.routes,

    );
  }
}
