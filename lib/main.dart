import 'package:assignment7/main_scree.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(Assignment7());
}


class Assignment7 extends StatelessWidget {
  const Assignment7({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MainScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}