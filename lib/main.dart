import 'package:flutter/material.dart';

void main() {
  runApp(const MyFoodApp());
}

// The main app wrapper
class MyFoodApp extends StatelessWidget {
  const MyFoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const FoodSelectorScreen(),
    );
  }
}

// The interactive screen
class FoodSelectorScreen extends StatefulWidget {
  const FoodSelectorScreen({super.key});

  @override
  State<FoodSelectorScreen> createState() => _FoodSelectorScreenState();
}

class _FoodSelectorScreenState extends State<FoodSelectorScreen> {
  // These variables hold the currently selected food.
  // We will start with Ayam Gepuk as the default.
  String currentImage = 'assets/ayamgepuk.jpg';
  String foodName = 'Ayam Gepuk';

  // This function updates the UI when a button is pressed
  void changeFood(String imagePath, String name) {
    setState(() {
      currentImage = imagePath;
      foodName = name;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amber[50],
      appBar: AppBar(
        title: const Text(
          'What\'s for Lunch?',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.deepOrange,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 1. The Title of the Food
            Text(
              foodName,
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.deepOrange,
              ),
            ),
            const SizedBox(height: 20),

            // 2. The Image Display with a nice border
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.deepOrange, width: 4),
                borderRadius: BorderRadius.circular(15),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  )
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(11),
                child: Image.asset(
                  currentImage,
                  height: 250,
                  width: 250,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 40),

            // 3. The Selection Buttons
            Wrap(
              spacing: 15,
              runSpacing: 15,
              alignment: WrapAlignment.center,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                  onPressed: () => changeFood('assets/ayamgepuk.jpg', 'Ayam Gepuk'),
                  child: const Text('Ayam Gepuk', style: TextStyle(color: Colors.white, fontSize: 16)),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                  onPressed: () => changeFood('assets/nasidagang.jpg', 'Nasi Dagang'),
                  child: const Text('Nasi Dagang', style: TextStyle(color: Colors.white, fontSize: 16)),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                  onPressed: () => changeFood('assets/nasikerabu.jpg', 'Nasi Kerabu'),
                  child: const Text('Nasi Kerabu', style: TextStyle(color: Colors.white, fontSize: 16)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}