
import 'package:aahar/modules/custormer%20screen/screens/cart_screen.dart';
import 'package:aahar/widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:aahar/theme/app_colours.dart';

import 'package:aahar/modules/custormer%20screen/controller/auth_controller.dart';
import 'package:aahar/modules/custormer%20screen/controller/bottom_nav_controller.dart';

import 'package:aahar/modules/custormer%20screen/screens/home_screen.dart';
import 'package:aahar/modules/custormer%20screen/screens/categories_screen.dart';
import 'package:aahar/modules/custormer%20screen/screens/orders_screen.dart';
import 'package:aahar/modules/custormer%20screen/screens/profile_screen.dart';
import 'package:aahar/modules/custormer%20screen/controller/cart_controller.dart';

class CustomerMainScreen extends StatelessWidget {
  CustomerMainScreen({super.key});

 final BottomNavController navController =
    Get.put(BottomNavController());

final CartController cartController =
    Get.put(CartController());

final AuthController authController =
    Get.find<AuthController>();
 


  // All customer screens
  final List<Widget> screens = [
     HomeScreen(),
    const CategoriesScreen(),
    CartScreen(),
    const OrdersScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(

        // Custom AppBar
        appBar: CustomAppBar(
          title: 'AAHAR',
          showBackButton: false,
          actions: [
            IconButton(
              onPressed: () {
                authController.logout();
              },
              icon: const Icon(Icons.logout),
            ),
          ],
        ),

        // Display selected screen
        body: IndexedStack(
          index: navController.selectedIndex.value,
          children: screens,
        ),

        // Bottom Navigation
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: navController.selectedIndex.value,

          onTap: (index) {
            navController.changeIndex(index);
          },

          type: BottomNavigationBarType.fixed,

          selectedItemColor: AppColors.primary,
          unselectedItemColor: Colors.grey,

         
           items: const [
  BottomNavigationBarItem(
    icon: Icon(Icons.home_outlined),
    activeIcon: Icon(Icons.home),
    label: 'Home',
  ),

  BottomNavigationBarItem(
    icon: Icon(Icons.grid_view_outlined),
    activeIcon: Icon(Icons.grid_view),
    label: 'Categories',
  ),

  BottomNavigationBarItem(
    icon: Icon(Icons.shopping_cart_outlined),
    activeIcon: Icon(Icons.shopping_cart),
    label: 'Cart',
  ),

  BottomNavigationBarItem(
    icon: Icon(Icons.shopping_bag_outlined),
    activeIcon: Icon(Icons.shopping_bag),
    label: 'Orders',
  ),

  BottomNavigationBarItem(
    icon: Icon(Icons.person_outline),
    activeIcon: Icon(Icons.person),
    label: 'Profile',
  ),
],
        
        ),
      );
    });
  }
}
