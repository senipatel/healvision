import 'package:flutter/material.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Crate Account",
          style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
        ),
        automaticallyImplyLeading: false,
        centerTitle: true,
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: ListView(
            children: [
              // const SizedBox(height: 30),
              // const Text(
              //   "Create Account",
              //   style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              // ),
              const SizedBox(height: 30),
              _buildInputField(
                Icons.person,
                "enter your email/username here",
                label: "Username",
              ),

              _buildInputField(
                Icons.info_outline,
                "This will not be used and only kept as a record",
                label: "Full Name",
              ),

              _buildInputField(
                Icons.email,
                "someone@gmail.com",
                label: "Email",
              ),

              _buildInputField(
                Icons.lock,
                "******",
                label: "Password",
                isPassword: true,
              ),

              _buildInputField(Icons.phone, "******", label: "Contact No."),

              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _roundButton(Icons.arrow_back, () {
                    Navigator.pop(context);
                  }),
                  _buildButton("Next", () {
                    // Navigate to next
                  }),
                ],
              ),
              const SizedBox(height: 50), // Extra space at the bottom
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputField(
    IconData icon,
    String hint, {
    required String label,
    bool isPassword = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10),
        Text(label),
        const SizedBox(height: 5),
        TextField(
          obscureText: isPassword,
          decoration: InputDecoration(
            prefixIcon: Icon(icon),
            hintText: hint,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25.0),
            ),
          ),
        ),
        const SizedBox(height: 15),
      ],
    );
  }

  Widget _roundButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.redAccent,
          shape: BoxShape.circle,
        ),
        padding: const EdgeInsets.all(15),
        child: Icon(icon, color: Colors.white),
      ),
    );
  }

  Widget _buildButton(String label, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.redAccent,
        shape: StadiumBorder(),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12),
        child: Text(
          label,
          style: const TextStyle(fontSize: 16, color: Colors.white),
        ),
      ),
    );
  }
}
