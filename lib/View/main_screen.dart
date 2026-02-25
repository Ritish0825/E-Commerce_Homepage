import 'package:flutter/material.dart';
import 'package:flutter_project/View/shopping_screen.dart';
import 'package:flutter_project/View/widgets/custom_bottom_navbar.dart';
import 'package:flutter_project/View/wishlist_screen.dart';
import 'package:flutter_project/controllers/navigation_controller.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../controllers/theme_controller.dart';
import 'account_screen.dart';
import 'home_screen.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final NavigationController navigationController = Get.find<NavigationController>();

    return GetBuilder<ThemeController>(
      builder: (themeController) =>
          Scaffold(
            backgroundColor: Theme
                .of(context)
                .scaffoldBackgroundColor,
            body: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: Obx(
                    () =>
                    IndexedStack(
                        key: ValueKey(navigationController.currentIndex.value),
                        index: navigationController.currentIndex.value,
                        children: const [
                          HomeScreen(),
                          ShoppingScreen(),
                          WishlistScreen(),
                          AccountScreen(),
                        ]
                    ), // IndexedStack
              ), // Obx
            ), // AnimatedSwitcher
            bottomNavigationBar: const CustomBottomNavbar(),
          ), // Scaffold // GetBuilder
    );
  }
}
