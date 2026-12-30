import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'data/cart_controller.dart';
import 'screens/main_navigation.dart';

// Main function to start the application
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    final app = await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    debugPrint('FIREBASE CONNECTED! Project ID: ${app.options.projectId}');
  } catch (e) {
    debugPrint('FIREBASE CONNECTION FAILED: $e');
  }
  runApp(const MakanLahApp());
}

// Main application widget
class MakanLahApp extends StatefulWidget {
  const MakanLahApp({super.key});

  @override
  State<MakanLahApp> createState() => _MakanLahAppState();
}

class _MakanLahAppState extends State<MakanLahApp> {
  // Create one cart controller for the whole application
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

      // Set the theme and colours of the application
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFFF9F2),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB71C1C),
          primary: const Color(0xFFB71C1C),
          secondary: const Color(0xFFFFC107),
        ),
      ),

      // Open the main navigation screen
      home: MainNavigation(
        cartController: cartController,
      ),
    );
  }
}
