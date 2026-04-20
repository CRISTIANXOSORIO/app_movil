import 'package:flutter/material.dart';

class Vista2Screen extends StatelessWidget {
  const Vista2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('musica y generos favoritos'),
      ),
      body: const Center(
        child: Text('salsa,vallenato,hip hop,reggaeton,rock'),
      ),
    );
  }
}