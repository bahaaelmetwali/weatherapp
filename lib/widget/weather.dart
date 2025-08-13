import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weatherapp/cubits/get_weather_cubit/get_weather_cubit.dart';

class WeatherInfo extends StatelessWidget {
  const WeatherInfo({
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    var weathermodel = BlocProvider.of<GetWeatherCubit>(context).weatherModel;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Weather',
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          IconButton(
            onPressed: () {},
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
              weathermodel.cityName,
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            Text(
              'updated ${weathermodel.date.hour}:${weathermodel.date.minute}',
              style: TextStyle(fontSize: 22),
            ),
            SizedBox(
              height: 20,
            ),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: SizedBox(
                    height: 70,
                    width: 70,
                    child: Image(
                        image: NetworkImage("https:${weathermodel.image}"))),
              ),
              Text(
                weathermodel.currentTemp.toString(),
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text("maxTemp:${weathermodel.maxTemp.round().toString()}"),
                    Text("maxTemp:${weathermodel.minTemp.round().toString()}")
                  ],
                ),
              )
            ]),
            SizedBox(
              height: 20,
            ),
            Text(
              weathermodel.condition,
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
