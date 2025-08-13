import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weatherapp/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:weatherapp/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:weatherapp/widget/WeatherisLoading.dart';
import 'package:weatherapp/widget/noweather.dart';
import 'package:weatherapp/widget/weather.dart';
import 'package:weatherapp/widget/weatherFailure.dart';

class Homeview extends StatelessWidget {
  const Homeview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetWeatherCubit, WeatherState>(
      builder: (context, state) {
        if (state is NoWeatherState) {
          return Noweather();
        } else if (state is WeatherLoadingState) {
          return Weatherisloading();
        } else if (state is WeatherLoadedState) {
          return WeatherInfo();
        } else {
          return WeatherFailure();
        }
      },
    );
  }
}
