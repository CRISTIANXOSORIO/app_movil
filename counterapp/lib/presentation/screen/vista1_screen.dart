import 'package:flutter/material.dart';

class Vista1Screen extends StatelessWidget {
  const Vista1Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('playas favoritas'),
      ),
      body: const Center(
        child: Text('punta arena, playa blanca, isla san andres, isla del rosario'),
      ),
    );
  }
}