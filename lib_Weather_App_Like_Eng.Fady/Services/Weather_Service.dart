import 'package:dio/dio.dart';
import 'package:flutter_news_new_app/Models/Weather_Model.dart';

class WeatherService {
  static Dio dio = Dio();

  static searchWeather(String location) async {
    try {
      Response response = await dio.get('https://api.weatherapi.com/v1/forecast.json?key=83fd82f0603846f2bc3140520231703&q=$location&days=1');
      return WeatherModel.fromJson(response.data);
    } catch (e) {
      throw Exception(e);
    } 
  }
}