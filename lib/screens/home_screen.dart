
import 'package:flutter/material.dart';

import '../data/cart_controller.dart';
import '../data/food_data.dart';
import '../models/food_model.dart';
import '../widgets/food_card.dart';
import '../widgets/food_category.dart';
import '../widgets/search_box.dart';
import 'food_detail_screen.dart';

// Homepage of the MakanLah application
class HomeScreen extends StatefulWidget {
  final CartController cartController;
  final VoidCallback onBrowseMenu;

  const HomeScreen({
    super.key,
    required this.cartController,
    required this.onBrowseMenu,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Store the selected category and search text
  String selectedCategory = 'All';
  String searchText = '';

  // Filter food based on category and search input
  List<FoodItem> get visibleFoods {
    return foodItems.where((food) {
      final categoryMatch = selectedCategory == 'All' ||
          food.category == selectedCategory;

      final searchMatch =
      food.name.toLowerCase().contains(searchText.toLowerCase());

      return categoryMatch && searchMatch;
    }).toList();
  }

  // Open the selected food details page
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
    // Get products marked as popular
    final popularFoods =
    foodItems.where((food) => food.isPopular).toList();

    // Decide which products to display
    final displayedFoods =
    searchText.isNotEmpty || selectedCategory != 'All'
        ? visibleFoods
        : popularFoods;

    return CustomScrollView(
      // Use slivers to create a scrollable homepage
      slivers: [
        SliverToBoxAdapter(
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Display the application name and welcome message
                  Row(
                    children: [
                      const CircleAvatar(
                        backgroundColor: Color(0xFFFFE6A1),
                        child: Icon(
                          Icons.restaurant,
                          color: Color(0xFFB71C1C),
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Welcome to'),
                            Text(
                              'MakanLah!',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFB71C1C),
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: widget.onBrowseMenu,
                        icon: const Icon(Icons.restaurant_menu),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  // Search for food products
                  SearchBox(
                    onChanged: (value) {
                      setState(() {
                        searchText = value;
                      });
                    },
                  ),

                  const SizedBox(height: 18),

                  // Display the main home banner
                  ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: Image.asset(
                      'assets/banners/homebanner.png',
                      width: double.infinity,
                      height: 145,
                      fit: BoxFit.cover,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Display the promotion banner
                  ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: Image.asset(
                      'assets/banners/makanlahpromotion.jpg',
                      width: double.infinity,
                      height: 125,
                      fit: BoxFit.cover,
                    ),
                  ),

                  const SizedBox(height: 22),

                  // Section heading for food categories
                  const Text(
                    'Explore Categories',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Display categories in a horizontal list
                  SizedBox(
                    height: 100,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedCategory = 'All';
                            });
                          },
                          child: SizedBox(
                            width: 65,
                            height: 100,
                            child: Center(
                              child: Text(
                                'All',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: selectedCategory == 'All'
                                      ? const Color(0xFFB71C1C)
                                      : Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 15),
                        FoodCategory(
                          title: 'Rice',
                          image: 'assets/categories/categoriesfood.jpg',
                          selected: selectedCategory == 'Rice',
                          onTap: () => setState(
                                () => selectedCategory = 'Rice',
                          ),
                        ),
                        const SizedBox(width: 15),
                        FoodCategory(
                          title: 'Noodles',
                          image: 'assets/categories/categoriesnoodle.jpg',
                          selected: selectedCategory == 'Noodles',
                          onTap: () => setState(
                                () => selectedCategory = 'Noodles',
                          ),
                        ),
                        const SizedBox(width: 15),
                        FoodCategory(
                          title: 'Beverages',
                          image: 'assets/categories/categoriesbeverage.jpg',
                          selected: selectedCategory == 'Beverages',
                          onTap: () => setState(
                                () => selectedCategory = 'Beverages',
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Display the popular food section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        searchText.isEmpty
                            ? 'Popular Malaysian Food'
                            : 'Search Results',
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: widget.onBrowseMenu,
                        child: const Text('See all'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),

        // Display food products using a grid layout
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(18, 0, 18, 22),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate(
                  (context, index) {
                final food = displayedFoods[index];

                return FoodCard(
                  food: food,

                  // Open food details when tapped
                  onTap: () => openFood(food),

                  // Add the selected food to the cart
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
              childCount: displayedFoods.length,
            ),

            // Set the number and spacing of food cards
            gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 14,
              crossAxisSpacing: 14,
              childAspectRatio: 0.76,
            ),
          ),
        ),
      ],
    );
  }
}
