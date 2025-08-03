import 'package:flutter/material.dart';
import 'package:healvision/sign_up_page.dart'; // Assuming this is your project name

import 'home.dart'; // Make sure home.dart exists and defines a Home widget

class SignInPage extends StatelessWidget {
  const SignInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          // Added const
          "Log In",
          style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          // Wrap the Column with SingleChildScrollView
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 30),
                const Text(
                  "Welcome!",
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                Image.asset('assets/flower_hand.png', height: 100),

                const SizedBox(height: 30),
                // Email or Username
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text("Email or Username"),
                ),
                const SizedBox(height: 5),
                _buildInputField(Icons.person, "enter your email"),

                const SizedBox(height: 20),
                // Password
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text("Password"),
                ),
                const SizedBox(height: 5),
                _buildInputField(Icons.lock, "******", isPassword: true),

                const Align(
                  alignment: Alignment.centerRight,
                  child: Text("Forgot Password?"),
                ),

                const SizedBox(height: 20),
                _buildButton("Log In", () {
                  // Basic validation example (you'll want more robust validation)
                  // For now, directly navigating
                  Navigator.pushReplacement(
                    // Using pushReplacement if you don't want to go back to SignIn
                    context,
                    MaterialPageRoute(builder: (_) => const Home()),
                  );
                }, color: Colors.redAccent),

                const SizedBox(height: 30), // Spacing before "or"

                Row(
                  children: const [
                    // Added const
                    Expanded(child: Divider()),
                    Padding(
                      // Added padding around "or" for better spacing
                      padding: EdgeInsets.symmetric(horizontal: 8.0),
                      child: Text(" or "),
                    ),
                    Expanded(child: Divider()),
                  ],
                ),

                const SizedBox(height: 30), // Spacing after "or"

                _buildButton("Create Account", () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SignUpPage()),
                  );
                }, color: Colors.redAccent),
                const SizedBox(height: 30), // Added some padding at the bottom
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInputField(
    IconData icon,
    String hint, {
    bool isPassword = false,
  }) {
    return TextField(
      obscureText: isPassword,
      decoration: InputDecoration(
        prefixIcon: Icon(icon),
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(25.0)),
      ),
    );
  }

  Widget _buildButton(
    String label,
    VoidCallback onPressed, {
    required Color color,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: const StadiumBorder(), // Added const
        ),
        onPressed: onPressed,
        child: Text(
          label,
          style: const TextStyle(color: Colors.white),
        ), // Added const
      ),
    );
  }
}
