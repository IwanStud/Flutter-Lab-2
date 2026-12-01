
import 'package:flutter/material.dart';

import '../data/cart_controller.dart';
import '../models/food_model.dart';
import 'order_screen.dart';

// Shopping cart screen
class CartScreen extends StatelessWidget {
  final CartController cartController;

  const CartScreen({
    super.key,
    required this.cartController,
  });

  @override
  Widget build(BuildContext context) {
    // Listen for changes in the shopping cart
    return AnimatedBuilder(
      animation: cartController,
      builder: (context, child) {
        final items = cartController.cartItems;

        return Scaffold(
          appBar: AppBar(
            title: const Text('My Cart'),
          ),

          // Display a message if the cart is empty
          body: items.isEmpty
              ? const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.shopping_bag_outlined,
                  size: 75,
                  color: Colors.black26,
                ),
                SizedBox(height: 12),
                Text(
                  'Your cart is empty',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text('Add your favourite Malaysian food!'),
              ],
            ),
          )
              : Column(
            children: [
              // Display all products in the cart
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final food = items[index].key;
                    final quantity = items[index].value;

                    return CartItemTile(
                      food: food,
                      quantity: quantity,
                      cartController: cartController,
                    );
                  },
                ),
              ),

              // Display subtotal and checkout button
              Container(
                padding: const EdgeInsets.all(20),
                color: Colors.white,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Subtotal',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'RM ${cartController.subtotal.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFB71C1C),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                          const Color(0xFFB71C1C),
                          foregroundColor: Colors.white,
                        ),

                        // Navigate to the order summary screen
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => OrderScreen(
                                cartController: cartController,
                              ),
                            ),
                          );
                        },
                        child: const Text(
                          'Continue to Order Summary',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// Reusable widget for each item inside the cart
class CartItemTile extends StatelessWidget {
  final FoodItem food;
  final int quantity;
  final CartController cartController;

  const CartItemTile({
    super.key,
    required this.food,
    required this.quantity,
    required this.cartController,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          // Display the food image
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              food.image,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 12),

          // Display food name, price and quantity controls
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  food.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text('RM ${food.price.toStringAsFixed(2)}'),

                // Buttons to increase or decrease quantity
                Row(
                  children: [
                    IconButton(
                      onPressed: () =>
                          cartController.decreaseItem(food),
                      icon: const Icon(Icons.remove_circle_outline),
                    ),
                    Text('$quantity'),
                    IconButton(
                      onPressed: () =>
                          cartController.addItem(food),
                      icon: const Icon(Icons.add_circle_outline),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Remove the product from the cart
          IconButton(
            onPressed: () => cartController.removeItem(food),
            icon: const Icon(
              Icons.delete_outline,
              color: Colors.red,
            ),
          ),
        ],
      ),
    );
  }
}
