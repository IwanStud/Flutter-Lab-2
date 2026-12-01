
import 'package:flutter/material.dart';

import '../data/cart_controller.dart';
import '../models/food_model.dart';

// Display detailed information about the selected food
class FoodDetailScreen extends StatelessWidget {
  final FoodItem food;
  final CartController cartController;

  const FoodDetailScreen({
    super.key,
    required this.food,
    required this.cartController,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Food Details'),
      ),
      body: Column(
        children: [
          // Display food information in a scrollable area
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(18),
              children: [
                // Display the selected food image
                ClipRRect(
                  borderRadius: BorderRadius.circular(22),
                  child: Image.asset(
                    food.image,
                    height: 260,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(height: 20),

                // Display the food name
                Text(
                  food.name,
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                // Display the food price
                Text(
                  'RM ${food.price.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFB71C1C),
                  ),
                ),

                const SizedBox(height: 15),

                // Display the food description
                Text(
                  food.description,
                  style: const TextStyle(
                    fontSize: 15,
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 12),

                // Display the food category
                Chip(
                  label: Text(food.category),
                  backgroundColor: const Color(0xFFFFE6A1),
                ),
              ],
            ),
          ),

          // Add-to-cart button at the bottom of the screen
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFB71C1C),
                    foregroundColor: Colors.white,
                  ),

                  // Add the selected food to the cart
                  onPressed: () {
                    cartController.addItem(food);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${food.name} added to cart'),
                      ),
                    );
                  },
                  icon: const Icon(Icons.add_shopping_cart),
                  label: const Text('Add to Cart'),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
