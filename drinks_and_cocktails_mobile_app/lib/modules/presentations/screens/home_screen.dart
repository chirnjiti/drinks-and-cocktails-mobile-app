import 'package:cached_network_image/cached_network_image.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/config/routes/routes.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/config/theme/theme.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/presentations/custom_widgets/bottom_navigation.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/presentations/get_x_state/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

class HomePage extends StatelessWidget {
  final c = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.black,
      bottomNavigationBar: bottomNav(),
      body: SafeArea(
        child:  SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: size.height * 0.45,
                    margin: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      image: const DecorationImage(
                        image: NetworkImage(
                          "https://www.thecocktaildb.com/images/media/drink/rtpxqw1468877562.jpg",
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        gradient: LinearGradient(
                          colors: [AppTheme.primary.withOpacity(.7), Colors.transparent],
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Featured Recipes",
                              style: TextStyle(color: AppTheme.teal)),
                          const SizedBox(height: 8),
                          Text("Harvey Wallbanger",
                              style:
                              Get.textTheme.displayMedium,
                              
                              

                                  
                                  ),
                          const SizedBox(height: 8),
                          const Row(
                            children: [
                              Text("Strong", style: TextStyle(color: AppTheme.secondary)),
                              SizedBox(width: 12),
                              Icon(Icons.favorite, color: AppTheme.secondary, size: 16),
                              SizedBox(width: 4),
                              Text("850", style: TextStyle(color: AppTheme.secondary)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Today Recipes",
                            style: TextStyle(color: AppTheme.secondary, fontSize: 20)),
                        Obx(() => DropdownButton<String>(
                              dropdownColor: AppTheme.primary,
                                value: c.selectedCategory.value.isEmpty
                                  ? null
                                  : c.selectedCategory.value,
                              hint: const Text("Filter",
                                  style: TextStyle(color: AppTheme.secondary)),
                              icon: const Icon(Icons.filter_list, color: AppTheme.secondary),
                              underline: const SizedBox(),
                              items: c.categories
                                  .map((e) => DropdownMenuItem(
                                        value: e.name,
                                        child: Text(e.name,
                                            style: const TextStyle(
                                                color:AppTheme.secondary)),
                                      ))
                                  .toList(),
                              onChanged: (v) {
                               if (v != null) c.fetchDrinks(v);
                              },
                            )),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                 
                 Obx(() => c.loading.value
                      ? const Center(child: CircularProgressIndicator())
                      : GridView.builder(
                          shrinkWrap: true,
                           physics: const NeverScrollableScrollPhysics(),
                          padding: const EdgeInsets.all(16),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 16,
                            crossAxisSpacing: 16,
                            childAspectRatio: .75,
                          ),
                          itemCount: c.drinks.length,
                          itemBuilder: (_, i) {
                            final d = c.drinks[i];
                            return InkWell(
                              onTap: () {
                              Get.toNamed(AppRoutes.drinkDetails, arguments: c.drinks[i].idDrink);

                              },
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(16),
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    CachedNetworkImage(imageUrl: d.strDrinkThumb),
                                    // Image.network(d.strDrinkThumb, fit: BoxFit.cover),
                                    Container(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            AppTheme.primary.withOpacity(.7),
                                            Colors.transparent
                                          ],
                                          begin: Alignment.bottomCenter,
                                          end: Alignment.topCenter,
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      bottom: 12,
                                      left: 12,
                                      right: 12,
                                      child: Text(d.strDrink,
                                          style: const TextStyle(
                                              color: AppTheme.secondary,
                                              fontWeight: FontWeight.bold)),
                                    )
                                  ],
                                ),
                              ),
                            );
                          },
                        )),
                ],
              ),
            )),
      
    );
  }
}
