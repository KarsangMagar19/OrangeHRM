import 'package:flutter/material.dart';

class MultipleValueScreen extends StatefulWidget {
  static const String routeName = "/Multiple-value-Screen";
  final String text;
  final String bodytext;
  const MultipleValueScreen(
      {super.key, required this.text, required this.bodytext});

  @override
  State<MultipleValueScreen> createState() => _MultipleValueScreenState();
}

class _MultipleValueScreenState extends State<MultipleValueScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.text),
      ),
      body: Center(
        child: Text(widget.bodytext),
      ),
    );
  }
}
