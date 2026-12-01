
import 'package:flutter/material.dart';

import '../data/cart_controller.dart';
import '../widgets/bottom_nav_bar.dart';
import 'home_screen.dart';
import 'menu_screen.dart';
import 'cart_screen.dart';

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
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(
        cartController: widget.cartController,
        onBrowseMenu: () => setState(() => selectedIndex = 1),
      ),
      MenuScreen(cartController: widget.cartController),
      CartScreen(cartController: widget.cartController),
    ];

    return AnimatedBuilder(
      animation: widget.cartController,
      builder: (context, child) {
        return Scaffold(
          body: IndexedStack(
            index: selectedIndex,
            children: pages,
          ),
          bottomNavigationBar: AppBottomNavBar(
            currentIndex: selectedIndex,
            cartCount: widget.cartController.totalItems,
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
