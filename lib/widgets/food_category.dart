
import 'package:flutter/material.dart';

// Display food categories with their images
class FoodCategory extends StatelessWidget {
  final String title;
  final String image;
  final bool selected;
  final VoidCallback onTap;

  const FoodCategory({
    super.key,
    required this.title,
    required this.image,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // Change the selected category when tapped
      onTap: onTap,
      child: Column(
        children: [
          // Display the category image
          Container(
            width: 65,
            height: 65,
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: selected
                    ? const Color(0xFFB71C1C)
                    : Colors.transparent,
                width: 2,
              ),
            ),
            child: ClipOval(
              child: Image.asset(
                image,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const ColoredBox(
                  color: Color(0xFFF1E6DA),
                  child: Icon(Icons.restaurant),
                ),
              ),
            ),
          ),

          const SizedBox(height: 6),

          // Display the category name
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              fontWeight:
              selected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
