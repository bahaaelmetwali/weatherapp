import 'package:flutter/material.dart';

class Weatherisloading extends StatelessWidget {
  const Weatherisloading({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Weather is Loading'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            Text('Please Wait'),
          ],
        ),
      ),
    );
  }
}
