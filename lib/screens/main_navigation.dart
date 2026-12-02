
import 'package:flutter/material.dart';

import '../data/cart_controller.dart';
import '../widgets/bottom_nav_bar.dart';
import 'home_screen.dart';
import 'menu_screen.dart';
import 'cart_screen.dart';
import 'membership_screen.dart';

// Manage navigation between application screens
class MainNavigation extends StatefulWidget {
  final CartController cartController;

  const MainNavigation({
    super.key,
    required this.cartController,
  });

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {

  // Store the selected navigation index
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {

    // List of all application screens
    final pages = [
      HomeScreen(
        cartController: widget.cartController,
        onBrowseMenu: () => setState(() => selectedIndex = 1),
      ),

      MenuScreen(
        cartController: widget.cartController,
      ),

      CartScreen(
        cartController: widget.cartController,
      ),

      // New membership screen
      const MembershipScreen(),
    ];

    // Update the interface when cart information changes
    return AnimatedBuilder(
      animation: widget.cartController,
      builder: (context, child) {
        return Scaffold(

          // Display the selected screen
          body: IndexedStack(
            index: selectedIndex,
            children: pages,
          ),

          // Display all four navigation buttons
          bottomNavigationBar: AppBottomNavBar(
            currentIndex: selectedIndex,
            cartCount: widget.cartController.totalItems,

            // Change to the selected screen
            onTap: (index) {
              setState(() {
                selectedIndex = index;
              });
            },
          ),
        );
      },
    );
  }
}
