import 'package:flutter/material.dart';

class Vista3Screen extends StatelessWidget {
  const Vista3Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('comidas fovoritas para mi'),
      ),
      body: const Center(
        child: Text('pescado frito y en viuda, sancochos, asados, jugos naturales'),
      ),
    );
  }
}