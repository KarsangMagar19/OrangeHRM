import 'package:flutter/material.dart';

class SingleValueScreen extends StatelessWidget {
  static const String routeName = "/Single-Value-Screen";
  final String text;
  const SingleValueScreen({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(text),
      ),
    );
  }
}
