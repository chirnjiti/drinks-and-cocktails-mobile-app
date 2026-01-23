import 'package:drinks_and_cocktails_mobile_app/modules/config/theme/theme.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/features/custom_widgets/shimmer.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/get_x_state_mang/drinks_details_controller.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/services/util/tr.util.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:go_router/go_router.dart';

class DrinkDetailPage extends StatefulWidget {
  final String id;
  const DrinkDetailPage({super.key, required this.id});

  @override
  State<DrinkDetailPage> createState() => _DrinkDetailPageState();
}

class _DrinkDetailPageState extends State<DrinkDetailPage> {
  final c = Get.find<DrinkDetailController>();

  @override
  void initState() {
    super.initState();
    c.fetchDetail(widget.id); 
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppTheme.primary,
      body: Obx(() {
        if (c.loading.value) {
          return const DrinkDetailShimmer();
        }

        if (c.error.isNotEmpty) {
          return Center(
            child: Text(
              c.error.value,
              style: const TextStyle(color: AppTheme.secondary),
            ),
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
                      height: size.height * 0.5,
               
  color: AppTheme.primary.withAlpha(128),//50 % opacity

                    ),
                    Positioned(
                      top: 16,
                      left: 16,
                      child: CircleAvatar(
                        backgroundColor: AppTheme.primary,
                        child: IconButton(
                          icon: const Icon(Icons.close,
                              color: AppTheme.secondary),
                          onPressed: () => context.pop()
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 20,
                      left: 20,
                      right: 20,
                      child: Text(
                        d.name,
                        style: Get.textTheme.headlineMedium,
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                       Text(
                        trText("ingredient"),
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
                              style: const TextStyle(color: AppTheme.grey),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        d.instructions,
                        style: const TextStyle(color: AppTheme.grey),
                      ),
                      SizedBox(height: size.height * 0.1),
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
                          child: Text(
                            trText('drinkButton'),
                            style: Get.textTheme.titleLarge
                                ?.copyWith(color: AppTheme.primary),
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
