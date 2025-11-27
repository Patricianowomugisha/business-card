import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void main() {
  runApp(const BusinessCardApp());
}

class BusinessCardApp extends StatelessWidget {
  const BusinessCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const BusinessCardScreen(),
    );
  }
}

class BusinessCardScreen extends StatelessWidget {
  const BusinessCardScreen({super.key});

  final Color mainColor = const Color.fromARGB(255, 88, 45, 241);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // ← WHITE BACKGROUND
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Profile Image
            const CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage("images/pat.jpg"),
            ),

            const SizedBox(height: 15),

            // Name
            Text(
              "ENG. PATRICIA NOWOMUGISHA",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: mainColor,
                letterSpacing: 1.5,
              ),
            ),

            // Job Title
            Text(
              "Software Engineer",
              style: TextStyle(
                fontSize: 18,
                color: mainColor.withOpacity(0.7),
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 20),

            // Divider Line
            Container(
              width: 150,
              height: 1.5,
              color: mainColor.withOpacity(0.4),
            ),

            const SizedBox(height: 20),

            // Contact Info: Phone
            Container(
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.phone, color: mainColor),
                  const SizedBox(width: 10),
                  const Text("0770343407", style: TextStyle(fontSize: 16)),
                ],
              ),
            ),

            // Contact Info: Email
            Container(
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.email, color: mainColor),
                  const SizedBox(width: 10),
                  const Text(
                    "patriciakarekyezi@gmail.com",
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Social Media Icons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const FaIcon(FontAwesomeIcons.facebook),
                  color: mainColor,
                  iconSize: 28,
                  onPressed: () {},
                ),
                const SizedBox(width: 20),

                IconButton(
                  icon: const FaIcon(FontAwesomeIcons.linkedin),
                  color: mainColor,
                  iconSize: 28,
                  onPressed: () {},
                ),
                const SizedBox(width: 20),

                IconButton(
                  icon: const FaIcon(FontAwesomeIcons.snapchat),
                  color: mainColor,
                  iconSize: 28,
                  onPressed: () {},
                ),
                const SizedBox(width: 20),

                IconButton(
                  icon: const FaIcon(FontAwesomeIcons.twitter),
                  color: mainColor,
                  iconSize: 28,
                  onPressed: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
