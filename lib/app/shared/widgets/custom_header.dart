import 'package:flutter/material.dart';

class CustomHeader extends StatelessWidget {
  final  title;
  final double size;

  const CustomHeader({super.key, required this.title, required this.size});

  @override
  Widget build(BuildContext context) {
    return Text(
      '$title',
      style: TextStyle(
        fontSize: size,
        fontWeight: FontWeight.w800,
        height: 1.2,
        letterSpacing: 0,
      ),
      textAlign: TextAlign.center,
    );
  }
}
