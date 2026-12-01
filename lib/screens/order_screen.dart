
import 'package:flutter/material.dart';

import '../data/cart_controller.dart';

// Display the final order summary
class OrderScreen extends StatelessWidget {
  final CartController cartController;

  const OrderScreen({
    super.key,
    required this.cartController,
  });

  @override
  Widget build(BuildContext context) {
    // Listen for changes to the cart
    return AnimatedBuilder(
      animation: cartController,
      builder: (context, child) {
        final items = cartController.cartItems;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Order Summary'),
          ),

          // Check whether there are products to display
          body: items.isEmpty
              ? const Center(
            child: Text('There are no items in your order.'),
          )
              : Column(
            children: [
              // Display the selected products and quantities
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(18),
                  children: [
                    const Text(
                      'Review Your Order',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Calculate the total price for each product
                    ...items.map((entry) {
                      final food = entry.key;
                      final quantity = entry.value;
                      final total = food.price * quantity;

                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(food.name),
                        subtitle: Text('Quantity: $quantity'),
                        trailing: Text(
                          'RM ${total.toStringAsFixed(2)}',
                        ),
                      );
                    }),

                    const Divider(),

                    // Display the order type
                    const ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('Order Type'),
                      subtitle: Text(
                        'Demonstration order – no real payment',
                      ),
                      leading: Icon(Icons.shopping_bag_outlined),
                    ),
                  ],
                ),
              ),

              // Display the final amount and confirmation button
              SafeArea(
                top: false,
                child: Container(
                  color: Colors.white,
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'RM ${cartController.subtotal.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontSize: 20,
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

                          // Confirm the demonstration order
                          onPressed: () {
                            // Clear the cart after confirmation
                            cartController.clearCart();

                            // Show an order confirmation message
                            showDialog<void>(
                              context: context,
                              builder: (dialogContext) {
                                return AlertDialog(
                                  title: const Text(
                                    'Order Confirmed!',
                                  ),
                                  content: const Text(
                                    'Thank you for ordering with MakanLah. This is a demonstration order.',
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        // Close the confirmation message
                                        Navigator.of(dialogContext).pop();

                                        // Return to the cart screen
                                        Navigator.of(context).pop();
                                      },
                                      child: const Text('Done'),
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                          child: const Text('Confirm Order'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
