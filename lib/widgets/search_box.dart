
import 'package:flutter/material.dart';

// Reusable search box for finding food products
class SearchBox extends StatelessWidget {
  final ValueChanged<String> onChanged;

  const SearchBox({
    super.key,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      // Update the search whenever the user types
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: 'Search Malaysian favourites...',
        prefixIcon: const Icon(
          Icons.search,
          color: Color(0xFFB71C1C),
        ),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
