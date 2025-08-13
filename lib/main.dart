import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weatherapp/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:weatherapp/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:weatherapp/screens/homeview.dart';

void main() {
  runApp(WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetWeatherCubit(),
      child: MaterialApp(
        theme: ThemeData(
            appBarTheme: AppBarTheme(
              backgroundColor: Colors.orange, // ✅ لون الـ AppBar برتقالي
              foregroundColor: Colors.white, // ✅ لون الأيقونات والنصوص أبيض
              elevation: 0, // ✅ إزالة الظل (اختياري)
            ),
            textTheme: TextTheme(bodyLarge: TextStyle(color: Colors.black)),
            colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.orange)),
        debugShowCheckedModeBanner: false,
        home: Homeview(),
      ),
    );
  }
}
