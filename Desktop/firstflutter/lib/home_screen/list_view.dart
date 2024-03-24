import 'package:flutter/material.dart';

class ListViewClass extends StatelessWidget {
  const ListViewClass({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: ListView(
        padding: EdgeInsets.symmetric(
          horizontal: 10,
        ),
        children: [
          Container(
            color: Colors.red,
            width: double.infinity,
            height: 100,
          ),
          Container(
            color: Colors.blue,
            width: double.infinity,
            height: 100,
          ),
          Container(
            color: Colors.red,
            width: double.infinity,
            height: 100,
          ),
        ],
      ),
    );
  }
}
