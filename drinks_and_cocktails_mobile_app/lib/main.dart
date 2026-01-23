import 'package:drinks_and_cocktails_mobile_app/localization/app_translations.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/config/routes/routes.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/config/theme/theme.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/config/theme/theme_controller.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/data/models/category_detail_model.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/data/models/category_model.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/data/models/drink_details_model.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/get_x_state_mang/binding.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

import 'package:get/get_navigation/src/root/get_material_app.dart';

import 'package:hive_flutter/hive_flutter.dart';

Future<void> main() async {
  await Hive.initFlutter();
  WidgetsFlutterBinding.ensureInitialized(); 

  await Hive.initFlutter();

  Hive.registerAdapter(CategoryModelAdapter());
  Hive.registerAdapter(CategoryDetailsModelAdapter());
  Hive.registerAdapter(DrinkDetailModelAdapter());
  await Hive.openBox<CategoryModel>('categoryBox');
  await Hive.openBox<CategoryDetailsModel>('categoryDetailBox');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {


    return


     GetMaterialApp.router(
  debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
  themeMode: ThemeMode.system,
  routeInformationParser: AppRoutes.router.routeInformationParser,
  routerDelegate: AppRoutes.router.routerDelegate,
  routeInformationProvider: AppRoutes.router.routeInformationProvider,
  initialBinding: ControllerBinding(),
  translations: AppTranslations(),
  locale: const Locale('en', 'US'),
  fallbackLocale: const Locale('en', 'US'),


);

  }}  





     