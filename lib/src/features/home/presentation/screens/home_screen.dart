// lib/src/features/home/presentation/screens/home_screen.dart
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('¡Bienvenido!'),
      ),
      body: const Center(
        child: Text(
          'Has iniciado sesión correctamente.',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}