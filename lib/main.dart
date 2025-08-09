import 'package:flutter/material.dart';
import 'package:dice/homescreen.dart';

void main() {
  runApp(dice());
}

class dice extends StatelessWidget {
  const dice({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: Homescreen());
  }
}
