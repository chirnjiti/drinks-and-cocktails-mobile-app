import 'package:drinks_and_cocktails_mobile_app/modules/config/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BottomNav extends StatelessWidget {
  const BottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      backgroundColor: Get.theme.colorScheme.primary,
      selectedItemColor: AppTheme.yellow,
      unselectedItemColor: AppTheme.neutralLight,
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: "Home",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.abc_rounded),
          label: "Profile",
        ),
      ],
    );
  }
}
