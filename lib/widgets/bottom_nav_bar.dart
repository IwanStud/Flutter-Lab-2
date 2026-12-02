
import 'package:flutter/material.dart';

// Bottom navigation bar for the application
class AppBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final int cartCount;

  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.cartCount,
  });

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      // Highlight the selected screen
      selectedIndex: currentIndex,

      // Change screen when a button is tapped
      onDestinationSelected: onTap,

      destinations: [
        // Home button
        const NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home),
          label: 'Home',
        ),

        // Menu button
        const NavigationDestination(
          icon: Icon(Icons.restaurant_menu),
          label: 'Menu',
        ),

        // Cart button with item counter
        NavigationDestination(
          icon: Badge(
            isLabelVisible: cartCount > 0,
            label: Text('$cartCount'),
            child: const Icon(Icons.shopping_bag_outlined),
          ),
          selectedIcon: Badge(
            isLabelVisible: cartCount > 0,
            label: Text('$cartCount'),
            child: const Icon(Icons.shopping_bag),
          ),
          label: 'Cart',
        ),

        // Membership button
        const NavigationDestination(
          icon: Icon(Icons.card_membership_outlined),
          selectedIcon: Icon(Icons.card_membership),
          label: 'Membership',
        ),
      ],
    );
  }
}
