import 'package:drinks_and_cocktails_mobile_app/modules/config/routes/routes.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/services/networks/constants.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/services/util/tr.util.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      height: size.height,
      width: size.width,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppConstants.splashImage),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        // Dark overlay
        color: Colors.black.withAlpha(125),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: size.width * 0.07,
              vertical: size.height * 0.05,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Spacer(),

                Center(
                  child: Text(
                    trText('welcomeTitle'),
                    style: Theme.of(context).textTheme.headlineMedium

                  ),
                ),

                SizedBox(height: size.height * 0.04),

                SizedBox(
                  width: double.infinity,
                  height: size.height * 0.065,
                  child: ElevatedButton(
                    onPressed: () {
                      context.go(AppRoutes.home);

                      // Get.toNamed(AppRoutes.home);
                    },
                    style: Get.theme.elevatedButtonTheme.style,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          trText("getStarted"),
                          style: Theme.of(context).textTheme
.titleMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.arrow_forward, color: Colors.white),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
