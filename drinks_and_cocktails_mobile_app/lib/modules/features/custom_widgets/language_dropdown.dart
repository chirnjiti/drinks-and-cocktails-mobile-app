import 'package:drinks_and_cocktails_mobile_app/modules/config/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LanguageDropdown extends StatelessWidget {
  const LanguageDropdown({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.black.withAlpha(125),
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: Get.locale?.languageCode ?? 'en',
          dropdownColor: AppTheme.primary,
          icon: const Icon(Icons.language, color: AppTheme.secondary),
          style: const TextStyle(color: AppTheme.secondary),
          items: const [
            DropdownMenuItem(value: 'en', child: Text('English')),
            DropdownMenuItem(value: 'es', child: Text('Español')),
          ],
          onChanged: (value) {
            if (value == 'en') {
              Get.updateLocale(const Locale('en', 'US'));
            } else if (value == 'es') {
              Get.updateLocale(const Locale('es', 'ES'));
            }
          },
        ),
      ),
    );
  }
}
