import 'package:flutter/material.dart';
import 'package:flutter_news_new_app/Models/Weather_Model.dart';
import 'package:flutter_news_new_app/Services/Weather_Service.dart';

class WeatherProvider extends ChangeNotifier {
  WeatherModel? weatherModel;

  Future<void> searchWeather(String location) async {
    try {
      weatherModel = await WeatherService.searchWeather(location);
      notifyListeners();
    } catch (e) {
      throw Exception(e);
    }
  }
}