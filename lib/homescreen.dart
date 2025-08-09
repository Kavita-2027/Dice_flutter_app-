import 'dart:math';

import 'package:flutter/material.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  int leftDice = 4;
  int rightDice = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red[200],
      appBar: AppBar(
        backgroundColor: Colors.red[600],
        centerTitle: true,
        title: Text(
          'DICEE',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 30,
          ),
        ),
      ),
      body: GestureDetector(
        onTap: () {
          var random1 = Random().nextInt(5) + 1;
          var random2 = Random().nextInt(5) + 1;

          setState(() {
            leftDice = random1;
            rightDice = random2;
          });
        },
        child: Center(
          child: Row(
            children: [
              Expanded(
                child: Image(
                  image: AssetImage('images/dice$leftDice.png'),
                  height: 250,
                  width: 200,
                  color: Colors.black,
                ),
              ),
              Expanded(
                child: Image(
                  image: AssetImage('images/dice$rightDice.png'),
                  height: 250,
                  width: 200,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
