import 'package:drinks_and_cocktails_mobile_app/modules/config/theme/theme.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/presentations/custom_widgets/shimmer.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/presentations/get_x_state/drinks_details_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

class DrinkDetailPage extends StatelessWidget {
  final String id;
  DrinkDetailPage({required this.id});

  final c = Get.find<DrinkDetailController>();

  
  @override
Widget build(BuildContext context) {
      final size = MediaQuery.of(context).size;

  c.fetchDetail(id);

  return Scaffold(
    backgroundColor: AppTheme.primary,
    body: Obx(() {
      if (c.loading.value) {
        return drinkDetailShimmer(size);
      }
      if (c.error.isNotEmpty) {
        return Center(
          child: Text(c.error.value,
              style: const TextStyle(color: AppTheme.secondary)),
        );
      }

      final d = c.drink.value!;

      return SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  SizedBox(
                    height: size.height * 0.5,
                    width: double.infinity,
                    child: Image.network(d.image, fit: BoxFit.cover),
                  ),
                  Container(
   height: size.height * 0.5,                    color: AppTheme.primary.withOpacity(0.5),
                  ),
                  Positioned(
                    top: 16,
                    left: 16,
                    child: CircleAvatar(
                      backgroundColor: AppTheme.primary,
                      child: IconButton(
                        icon: const Icon(Icons.close,
                            color: AppTheme.secondary),
                        onPressed: () => Get.back(),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 20,
                    left: 20,
                    right: 20,
                    child: Text(
                      d.name,
                      style: Get.textTheme.headlineMedium
                    ),
                  ),
                ],
              ),

              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Ingredients",
                      style: TextStyle(
                          color: AppTheme.secondary, fontSize: 22),
                    ),
                    const SizedBox(height: 12),

                    Wrap(
                      spacing: 20,
                      runSpacing: 10,
                      children: d.ingredients.map((e) {
                        return SizedBox(
                          width: 140,
                          child: Text(
                            "${e.measure} ${e.name}",
                            style:
                                const TextStyle(color: Colors.white70),
                          ),
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 24),

                    Text(
                      d.instructions,
                      style: const TextStyle(color: Colors.white70),
                    ),

                     SizedBox(  height: size.height * 0.1,),

                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.accentOrange,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: () {},
                        child:  Text(
                          "Start mixing",
                          style: 
                                                        Get.textTheme.titleLarge?.copyWith(color:AppTheme.primary)

                            
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }),
  );
}
}
