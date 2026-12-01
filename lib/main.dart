
import 'package:flutter/material.dart';
import 'data/cart_controller.dart';
import 'screens/main_navigation.dart';

void main() {
  runApp(const MakanLahApp());
}

class MakanLahApp extends StatefulWidget {
  const MakanLahApp({super.key});

  @override
  State<MakanLahApp> createState() => _MakanLahAppState();
}

class _MakanLahAppState extends State<MakanLahApp> {
  final CartController cartController = CartController();

  @override
  void dispose() {
    cartController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MakanLah',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFFF9F2),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB71C1C),
          primary: const Color(0xFFB71C1C),
          secondary: const Color(0xFFFFC107),
        ),
      ),
      home: MainNavigation(
        cartController: cartController,
      ),
    );
  }
}
