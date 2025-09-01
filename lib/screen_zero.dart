
import 'package:assignment_3/first_screen.dart';
import 'package:flutter/material.dart';

class ScreenZero extends StatelessWidget {
  const ScreenZero({super.key});
  static const String routeName = "screenZero";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          SizedBox.expand(
              child: Image.asset("assets/images/bg.png", fit: BoxFit.cover,)
          ),
          Positioned(
            top: 420,
            left: 20,
            right: 100,
            child: Text(
              "Explore The Universe", style: TextStyle(
              color: Colors.white,
              fontSize: 48,
              fontWeight: FontWeight.bold,
              shadows: [
                Shadow(
                  blurRadius: 8,
                  color: Colors.black87,
                  offset: Offset(2, 2),
                ),
              ],

            ),
              textAlign: TextAlign.center,
            ),
          ),
          Positioned(
            bottom: 40,
            left: 20,
            right: 20,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const FirstScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Explore',
                    style: TextStyle(fontSize: 18, color: Colors.white ),
                  ),
                  Icon(Icons.arrow_forward),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
