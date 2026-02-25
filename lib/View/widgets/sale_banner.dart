import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../utils/app_textstyles.dart';

class SaleBanner extends StatelessWidget {
  const SaleBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor,
        borderRadius: BorderRadius.circular(12),
      ), // BoxDecoration
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Get Your',
                  style: AppTextStyle.withColor(
                    AppTextStyle.h3,
                    Colors.white,
                  ),
                ), // Text
                Text(
                  'Special Sale',
                  style: AppTextStyle.withColor(
                    AppTextStyle.withWeight(
                        AppTextStyle.h2,
                        FontWeight.bold
                    ),
                    Colors.white,
                  ),
                ),
                Text(
                    'Up to 40%',
                style: AppTextStyle.withColor(
                AppTextStyle.h3,
                    Colors.white
                ),
                )
              ],
            ), // Column
          ), // Expanded
          ElevatedButton(
            onPressed: () {

            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ), // EdgeInsets.symmetric
            ),
            child: Text(
              'Shop Now',
              style: AppTextStyle.buttonMedium,
            ), // Text
          ), // ElevatedButton

        ],
      ), // Row
    );
  }
}
