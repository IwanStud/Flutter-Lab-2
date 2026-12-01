
import 'package:flutter/material.dart';

import '../data/cart_controller.dart';
import '../data/food_data.dart';
import '../models/food_model.dart';
import '../widgets/food_card.dart';
import 'food_detail_screen.dart';

// Display the complete food and beverage menu
class MenuScreen extends StatefulWidget {
  final CartController cartController;

  const MenuScreen({
    super.key,
    required this.cartController,
  });

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  // Store the selected category and search text
  String selectedCategory = 'All';
  String searchText = '';

  // Filter products based on the selected category and search
  List<FoodItem> get filteredFoods {
    return foodItems.where((food) {
      final categoryMatch = selectedCategory == 'All' ||
          food.category == selectedCategory;

      final searchMatch =
      food.name.toLowerCase().contains(searchText.toLowerCase());

      return categoryMatch && searchMatch;
    }).toList();
  }

  // Open the selected food details
  void openFood(FoodItem food) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FoodDetailScreen(
          food: food,
          cartController: widget.cartController,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Our Menu',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          // Search field for food and beverages
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Search food or drinks...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // Display category filters using ChoiceChip
          SizedBox(
            height: 48,
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              scrollDirection: Axis.horizontal,
              children: foodCategories.map((category) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: selectedCategory == category,
                    onSelected: (_) {
                      setState(() {
                        selectedCategory = category;
                      });
                    },
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 8),

          // Display matching products in a grid
          Expanded(
            child: filteredFoods.isEmpty
                ? const Center(
              child: Text('No matching products found.'),
            )
                : GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filteredFoods.length,
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 0.76,
              ),

              // Build each food card using the selected data
              itemBuilder: (context, index) {
                final food = filteredFoods[index];

                return FoodCard(
                  food: food,

                  // Open the selected product
                  onTap: () => openFood(food),

                  // Add the product to the shopping cart
                  onAdd: () {
                    widget.cartController.addItem(food);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${food.name} added to cart'),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
