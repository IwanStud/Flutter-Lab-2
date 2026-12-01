
import 'package:flutter/foundation.dart';
import '../models/food_model.dart';
import 'food_data.dart';

// Manage all shopping cart activities
class CartController extends ChangeNotifier {
  // Store product IDs and their quantities
  final Map<String, int> _quantities = {};

  // Calculate the total quantity of products in the cart
  int get totalItems =>
      _quantities.values.fold(0, (total, quantity) => total + quantity);

  // Get all products that have been added to the cart
  List<MapEntry<FoodItem, int>> get cartItems {
    final List<MapEntry<FoodItem, int>> result = [];

    for (final entry in _quantities.entries) {
      // Find the food product using its ID
      final matching = foodItems.where(
            (food) => food.id == entry.key,
      );

      // Add the product and its quantity to the cart list
      if (matching.isNotEmpty && entry.value > 0) {
        result.add(MapEntry(matching.first, entry.value));
      }
    }

    return result;
  }

  // Calculate the total price of all products
  double get subtotal => cartItems.fold(
    0,
        (total, entry) => total + entry.key.price * entry.value,
  );

  // Add one product to the cart
  void addItem(FoodItem food) {
    _quantities[food.id] = (_quantities[food.id] ?? 0) + 1;
    notifyListeners();
  }

  // Reduce the quantity of a product
  void decreaseItem(FoodItem food) {
    final quantity = _quantities[food.id] ?? 0;

    if (quantity <= 1) {
      _quantities.remove(food.id);
    } else {
      _quantities[food.id] = quantity - 1;
    }

    notifyListeners();
  }

  // Remove a product completely from the cart
  void removeItem(FoodItem food) {
    _quantities.remove(food.id);
    notifyListeners();
  }

  // Remove all products from the cart
  void clearCart() {
    _quantities.clear();
    notifyListeners();
  }
}
