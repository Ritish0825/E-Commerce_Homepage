import 'package:flutter/material.dart';
import 'package:flutter_project/View/widgets/category_chips.dart';
import 'package:flutter_project/View/widgets/custom_search_bar.dart';
import 'package:flutter_project/View/widgets/sale_banner.dart';
import 'package:flutter_project/View/widgets/product_card.dart'; // ✅ ADDED
import 'package:flutter_project/models/product.dart'; // ✅ ADDED
import 'package:flutter_project/controllers/theme_controller.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // header section
              Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundImage: AssetImage('assets/images/avatar.jpg'),
                    ),
                    SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Good Morning!!',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Spacer(),
                    IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.notifications_outlined)),
                    IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.shopping_bag_outlined)),
                    GetBuilder<ThemeController>(
                        builder: (controller) => IconButton(
                          onPressed: () => controller.toggleTheme(),
                          icon: Icon(controller.isDarkMode
                              ? Icons.light_mode
                              : Icons.dark_mode),
                        ))
                  ],
                ),
              ),

              const CustomSearchBar(),
              const CategoryChips(),
              const SaleBanner(),

              // Popular Products Title
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Popular Product',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        'See All',
                        style: TextStyle(
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                    )
                  ],
                ),
              ),

              //Product List View
              GridView.builder(
                itemCount: products.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // 2 products side by side
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.75,
                ),
                itemBuilder: (context, index) {
                  return ProductCard(
                    product: products[index],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
