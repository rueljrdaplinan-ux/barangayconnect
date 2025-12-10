import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart'; // <--- 1. IMPORTANTE: Import Firebase Core
import 'splash_screen.dart'; // Import your splash screen

void main() async {
  // <--- 2. HIMUANG ASYNC
  WidgetsFlutterBinding.ensureInitialized(); // <--- 3. REQUIRED para sa Firebase
  await Firebase.initializeApp(); // <--- 4. INITIALIZE FIREBASE

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BarangayConnect',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const SplashScreen(), // Or Login/Home depending on your flow
    );
  }
}
