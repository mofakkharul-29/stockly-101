import 'package:flutter/material.dart';
import 'package:stockly_101/scratch_screen.dart';

class Stockly extends StatelessWidget {
  const Stockly({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Stockly',
      home: const ScratchScreen(),
    );
  }
}
