import 'package:drinks_and_cocktails_mobile_app/modules/config/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class DrinkDetailShimmer extends StatelessWidget {
  const DrinkDetailShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Shimmer.fromColors(
      baseColor: Colors.grey.shade800,
      highlightColor: Colors.grey.shade600,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: size.height * 0.5,
            width: double.infinity,
            color: AppTheme.grey,
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(height: 24, width: 150, color: AppTheme.grey),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 20,
                  runSpacing: 10,
                  children: List.generate(
                    6,
                    (index) => Container(
                      height: 16,
                      width: 120,
                      color: AppTheme.grey,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Container(
                    height: 14,
                    width: double.infinity,
                    color: AppTheme.grey),
                const SizedBox(height: 8),
                Container(
                    height: 14,
                    width: double.infinity,
                    color: AppTheme.grey),
                const SizedBox(height: 8),
                Container(
                    height: 14,
                    width: size.width * 0.6,
                    color: AppTheme.grey),
                const SizedBox(height: 40),
                Container(
                  height: 55,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppTheme.grey,
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
