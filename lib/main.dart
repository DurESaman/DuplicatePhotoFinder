import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'auth_gate.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Photo Finder',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF4F3F8),
        primaryColor: const Color(0xFF354DF5),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF354DF5),
        ),
        useMaterial3: true,
      ),
      home: const AuthGate(),
    );
  }
}
