import 'package:cached_network_image/cached_network_image.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/config/routes/routes.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/config/theme/theme.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/features/custom_widgets/language_dropdown.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/features/custom_widgets/shimmer.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/features/custom_widgets/toogle_button.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/get_x_state_mang/home_controller.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/services/networks/constants.dart';
import 'package:drinks_and_cocktails_mobile_app/modules/services/util/tr.util.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  final c = Get.find<HomeController>();
//  final drinks=Get.find<DrinkDetailController>();
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppTheme.primary,
      // bottomNavigationBar: BottomNav(),
      body: SafeArea(
        child:  SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
  children: [
                  Container(
                    height: size.height * 0.45,
                    margin: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      image: const DecorationImage(
                        image: NetworkImage(
AppConstants.sampleImageUrl                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        gradient: LinearGradient(
                          colors: [AppTheme.primary.withAlpha(125),
                           Colors.transparent],
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                           Text(trText('homeTitle'),
    style:Theme.of(context).textTheme.bodyLarge

                               
                              
                               ),                       const SizedBox(height: 8),
                          Text(trText('homeSubtitle'),
                        
                              style:Theme.of(context).textTheme.headlineLarge

                              
                              

                                  
                                  ),
                          const SizedBox(height: 8),
                           Row(
                            children: [
                              Text(
                                trText('imageTitle'),style: 
                               Theme.of(context).textTheme.labelLarge,
                                ),
                              SizedBox(width: 12),
                              Icon(Icons.favorite, color: AppTheme.secondary, size: 16),
                              SizedBox(width: 4),
                              Text(
trText('imageSubtitle')
                                , style:Theme.of(context).textTheme.labelLarge),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
      top: 12,
      left: 12,
      child: LanguageDropdown(),
    ),
                  ]),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                         Text(
                          trText("homeRecipes"),
                         

                            style: Theme.of(context).textTheme.headlineLarge),
                        Obx(() => DropdownButton<String>(
                              dropdownColor: AppTheme.primary,
                                value: c.selectedCategory.value.isEmpty
                                  ? null
                                  : c.selectedCategory.value,
                              hint:  Text(trText("filterHint")
                               ,
                                  style: Theme.of(context).textTheme.bodyLarge),
                              icon: const Icon(Icons.filter_list, color: AppTheme.secondary),
                              underline: const SizedBox(),
                              items: c.categories
                                  .map((e) => DropdownMenuItem(
                                        value: e.name,
                                        child: Text(e.name,
                                            style: Theme.of(context).textTheme.bodyLarge),
                                      ))
                                  .toList(),
                              onChanged: (v) {
                               if (v != null) c.fetchDrinks(v);
                              },
                            )),
                      ],
                    ),
                  ),

                 

                 
                 Obx(() => c.loading.value
                      ?  DrinkDetailShimmer()
                      : GridView.builder(
                          shrinkWrap: true,
                           physics: const NeverScrollableScrollPhysics(),
                          padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 12),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 12,
                            crossAxisSpacing: 14,
                            childAspectRatio: .77,
                          ),
                          itemCount: c.drinks.length,
                          itemBuilder: (_, i) {
                            final d = c.drinks[i];
                            return InkWell(
                              onTap: () {
                              // Get.toNamed(AppRoutes.drinkDetails, arguments: c.drinks[i].idDrink);
//  context.go(AppRoutes.drinkDetails,
//                                  extra: c.drinks[i].idDrink,
//                                  );     
                                                             context.push(AppRoutes.drinkDetails,
                                 extra: c.drinks[i].idDrink,
                                 );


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
                                            AppTheme.primary.withAlpha(128),
                                            Colors.transparent
                                          ],
                                          begin: Alignment.bottomCenter,
                                          end: Alignment.topCenter,
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      bottom:1,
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
