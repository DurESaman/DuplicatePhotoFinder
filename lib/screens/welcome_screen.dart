
import 'package:flutter/material.dart';
import 'login_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 160,
                width: 160,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(35),
                ),
                child: const Icon(
                  Icons.photo_library,
                  size: 85,
                  color: Color(0xFF354DF5),
                ),
              ),
              const SizedBox(height: 35),
              const Text(
                'Photo Finder',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Find, organize and manage your photos\nwith a smarter and simpler experience.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 17, color: Colors.grey),
              ),
              const SizedBox(height: 35),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Icon(Icons.search, color: Color(0xFF354DF5)),
                      Text('Find Photos'),
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.folder, color: Color(0xFF354DF5)),
                      Text('Organize'),
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.shield, color: Color(0xFF354DF5)),
                      Text('Private'),
                    ],
                  ),
                ],
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF354DF5),
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const LoginScreen(),
                      ),
                    );
                  },
                  child: const Text('Get Started', style: TextStyle(fontSize: 18)),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Your photos, beautifully organized.',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }
}
