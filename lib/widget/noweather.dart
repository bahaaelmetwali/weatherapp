import 'package:flutter/material.dart';
import 'package:weatherapp/screens/searchview.dart';

class Noweather extends StatelessWidget {
  const Noweather({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Weather',
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Searchview()),
              );
            },
            icon: Icon(
              Icons.search,
            ),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'there is no weather 😔 start',
              style: TextStyle(fontSize: 26),
            ),
            Text(
              'searching now 🔍',
              style: TextStyle(fontSize: 26),
            )
          ],
        ),
      ),
    );
  }
}
