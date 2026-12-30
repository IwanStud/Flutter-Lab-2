import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../data/cart_controller.dart';

// Display the final order summary
class OrderScreen extends StatefulWidget {
  final CartController cartController;

  const OrderScreen({
    super.key,
    required this.cartController,
  });

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  bool isSubmitting = false;

  Future<void> _confirmOrder() async {
    final items = widget.cartController.cartItems;
    if (items.isEmpty) return;

    setState(() {
      isSubmitting = true;
    });

    try {
      final user = FirebaseAuth.instance.currentUser;

      // Convert cart items into a list of maps for Firestore
      final orderItems = items.map((entry) {
        final food = entry.key;
        final quantity = entry.value;
        return {
          'name': food.name,
          'price': food.price,
          'quantity': quantity,
          'subtotal': food.price * quantity,
        };
      }).toList();

      // CREATE: Save the order to the 'orders' collection in Firestore
      await FirebaseFirestore.instance.collection('orders').add({
        'userId': user?.uid ?? 'guest',
        'userEmail': user?.email ?? 'guest',
        'items': orderItems,
        'total': widget.cartController.subtotal,
        'status': 'Confirmed',
        'createdAt': FieldValue.serverTimestamp(),
      });

      // UPDATE: Add +10 reward points to the logged-in user's Firestore doc
      if (user != null) {
        await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .update({
          'rewardPoints': FieldValue.increment(10),
        });
      }

      // Clear the cart after saving successfully
      widget.cartController.clearCart();

      if (!mounted) return;

      // Show an order confirmation message
      showDialog<void>(
        context: context,
        builder: (dialogContext) {
          return AlertDialog(
            title: const Text('Order Confirmed!'),
            content: const Text(
              'Thank you for ordering with MakanLah. Your order has been saved to Firestore and +10 reward points have been added.',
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
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to save order: $e')),
      );
    } finally {
      if (mounted) {
        setState(() {
          isSubmitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Listen for changes to the cart
    return AnimatedBuilder(
      animation: widget.cartController,
      builder: (context, child) {
        final items = widget.cartController.cartItems;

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
                        'Demonstration order – saved to Cloud Firestore',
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
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'RM ${widget.cartController.subtotal.toStringAsFixed(2)}',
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
                            backgroundColor: const Color(0xFFB71C1C),
                            foregroundColor: Colors.white,
                          ),
                          onPressed: isSubmitting ? null : _confirmOrder,
                          child: isSubmitting
                              ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                              : const Text('Confirm Order'),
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
