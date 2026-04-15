import 'package:flutter/material.dart';

class StyledText extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Text(
      "Hello world!",
      style: const TextStyle(
        color: Colors.white,
        fontSize: 40,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}