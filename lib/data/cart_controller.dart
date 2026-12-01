
import 'package:flutter/foundation.dart';
import '../models/food_model.dart';
import 'food_data.dart';

class CartController extends ChangeNotifier {
  final Map<String, int> _quantities = {};

  int get totalItems =>
      _quantities.values.fold(0, (total, quantity) => total + quantity);

  List<MapEntry<FoodItem, int>> get cartItems {
    final List<MapEntry<FoodItem, int>> result = [];

    for (final entry in _quantities.entries) {
      final matching = foodItems.where(
            (food) => food.id == entry.key,
      );

      if (matching.isNotEmpty && entry.value > 0) {
        result.add(MapEntry(matching.first, entry.value));
      }
    }

    return result;
  }

  double get subtotal => cartItems.fold(
    0,
        (total, entry) => total + entry.key.price * entry.value,
  );

  void addItem(FoodItem food) {
    _quantities[food.id] = (_quantities[food.id] ?? 0) + 1;
    notifyListeners();
  }

  void decreaseItem(FoodItem food) {
    final quantity = _quantities[food.id] ?? 0;

    if (quantity <= 1) {
      _quantities.remove(food.id);
    } else {
      _quantities[food.id] = quantity - 1;
    }

    notifyListeners();
  }

  void removeItem(FoodItem food) {
    _quantities.remove(food.id);
    notifyListeners();
  }

  void clearCart() {
    _quantities.clear();
    notifyListeners();
  }
}
