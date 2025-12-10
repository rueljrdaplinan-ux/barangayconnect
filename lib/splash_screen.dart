import 'package:flutter/material.dart';
import 'screen/login/login_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToLogin();
  }

  Future<void> _navigateToLogin() async {
    // Maghuwat ug 3 seconds usa mobalhin
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Kani nga color ang Dark Brown nga parehas sa imong screenshot
      backgroundColor: const Color(0xFF3E2723),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Ang Imong Logo
            Image.asset(
              'assets/Logo.png',
              width: 150, // Adjust lang ni kung gusto nimo padak-on
              height: 150,
            ),
            const SizedBox(height: 20), // Spacing
            // Ang Text nga "Barangay Connect"
            const Text(
              "Barangay Connect",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(
                  0xFFFFECB3,
                ), // Cream/Beige color para visible sa brown
              ),
            ),
          ],
        ),
      ),
    );
  }
}
