import 'package:flutter/material.dart';
import 'info_card.dart';

void main() {
  runApp(const ProfileCardApp());
}

class ProfileCardApp extends StatelessWidget {
  const ProfileCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Personal Profile',
        style: TextStyle(color: Colors.white),),
        centerTitle: true,
        elevation: 6,
        backgroundColor: Colors.teal,
      ),
      backgroundColor: Colors.black87,

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF009688), Color(0xFF004D40)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 55,
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage('assets/images/profile.jpg'),
                ),
              ),
              const SizedBox(height: 15),
              const Text(
                "Yaraib Bahadar",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 1.5,
                ),
              ),

              const Text(
                "Flutter Developer",
                style: TextStyle(
                  fontSize: 18,
                  fontStyle: FontStyle.italic,
                  color: Colors.white70,
                  letterSpacing: 2,
                ),
              ),

              const SizedBox(height: 25),

              const InfoCard(
                icon: Icons.phone,
                text: "+92 300 1234567",
              ),
              const InfoCard(
                icon: Icons.email,
                text: "yaraib@example.com",
              ),
              const InfoCard(
                icon: Icons.location_on,
                text: "Gujranwala, Pakistan",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
