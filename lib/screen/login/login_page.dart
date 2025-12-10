import 'package:flutter/material.dart';
import 'package:flutter_application_1/screen/home/home_page.dart';
// Importa ang imong sunod nga page puhon (example: HomePage)
// import 'home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _rememberMe = false; // Para sa Checkbox

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. Background Color (Dark Brown - Match sa Splash)
      backgroundColor: const Color(0xFF3E2723),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // --- LOGO & TITLE ---

              // Placeholder sa lingin nga logo (Ilisi ug Image.asset kung gusto nimo tong Logo.png)
              Container(
                width: 80,
                height: 80,
                decoration: const BoxDecoration(
                  color: Colors.white24, // Background sa logo circle
                  shape: BoxShape.circle,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Image.asset('assets/Logo.png'), // Imong Logo
                ),
              ),
              const SizedBox(height: 10),

              // Text: BarangayConnect
              const Text(
                "BarangayConnect",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFFFECB3), // Cream/Beige color
                ),
              ),

              const SizedBox(height: 30),

              // --- GRAY CARD CONTAINER ---
              Container(
                padding: const EdgeInsets.all(24.0),
                decoration: BoxDecoration(
                  color: const Color(0xFFBCAAA4), // Grayish-Brown Card color
                  borderRadius: BorderRadius.circular(20), // Rounded corners
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Username Label & Input
                    const Text(
                      "Username:",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _usernameController,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30), // Pill shape
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 15,
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    // Password Label & Input
                    const Text(
                      "Password:",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _passwordController,
                      obscureText: true,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30), // Pill shape
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 15,
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // Remember Me & Forgot Password Row
                    Row(
                      children: [
                        Checkbox(
                          value: _rememberMe,
                          onChanged: (value) {
                            setState(() {
                              _rememberMe = value!;
                            });
                          },
                          activeColor: const Color(0xFF3E2723),
                        ),
                        const Text("Remember"),
                        const Spacer(),
                        GestureDetector(
                          onTap: () {
                            // Forgot Password Logic
                          },
                          child: const Text(
                            "Forget password?",
                            style: TextStyle(
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // --- BUTTONS ---

                    // LOGIN BUTTON (Black/Dark)
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          // Login Logic Here
                          debugPrint("Login Clicked");
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black87, // Dark button
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: const Text(
                          "Log In",
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    // GUEST MODE BUTTON (Light)
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          // Guest Mode Logic - Balhin sa Home nga walay login
                          debugPrint("Guest Mode Clicked");

                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const HomePage(),
                            ),
                          );
                          // Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const HomePage()));
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(
                            0xFFEFEBE9,
                          ), // Light button
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: const Text(
                          "Guest Mode",
                          style: TextStyle(
                            color: Colors.black87,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Sign Up Link
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Don't have an account? "),
                        GestureDetector(
                          onTap: () {
                            // Sign Up Logic
                          },
                          child: const Text(
                            "Sign Up",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
