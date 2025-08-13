import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weatherapp/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:weatherapp/models/weathermodel.dart';

import '../../services/weatherservice.dart';

class GetWeatherCubit extends Cubit<WeatherState> {
  GetWeatherCubit() : super(NoWeatherState());
   late Weathermodel weatherModel ;

  getCurrentWeather({required String cityName}) async {
    try {
      emit(WeatherLoadingState());
      weatherModel = await WeatherService(dio: Dio()).getWeather(cityName);
      emit(WeatherLoadedState());
    } catch (e) {
      emit(WeatherFailureState());
    }
  }
}
