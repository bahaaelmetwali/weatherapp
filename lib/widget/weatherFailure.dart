import 'package:flutter/material.dart';
import 'package:weatherapp/screens/searchview.dart';

class  WeatherFailure extends StatelessWidget {
  const WeatherFailure({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Weather',
          style: TextStyle(color: Colors.white),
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
              color: Colors.white,
            ),
          ),
        ],
    
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Ops Please Try Later There was an error',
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
