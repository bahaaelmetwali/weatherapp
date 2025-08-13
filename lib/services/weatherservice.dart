import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:weatherapp/models/weathermodel.dart';

class WeatherService {
  final Dio dio;
  final String baseUrl = 'http://api.weatherapi.com/v1';
  final String apiKey = 'key=c2b7b320724843469fa52623251203';
  WeatherService({required this.dio});
  Future<Weathermodel> getWeather(String cityName) async {
    try {
      Response response =
          await dio.get('$baseUrl/forecast.json?$apiKey&q=$cityName&days=1');
      Weathermodel weatherModel = Weathermodel.fromjson(response.data);
      return weatherModel;
    } on DioException catch (e) {
      final String errorMassege = e.response?.data['error']['message'] ??
          'there was an error please try again';
      throw Exception(errorMassege);
    } catch (e) {
      log('error is : $e');
      throw Exception('there was an error please try again');
    }
  }
}
