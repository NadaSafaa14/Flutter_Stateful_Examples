class WeatherModel {
  String locationName;
  String lastUpdated; //"2026-12-01 10:00"
  num temp_c;
  String condition_text;
  num min_temp_c;
  num max_temp_c;
  String forecast_day_condition_text;
  String imageUrl;

  WeatherModel({
    required this.locationName,
    required this.lastUpdated,
    required this.temp_c,
    required this.condition_text,
    required this.min_temp_c,
    required this.max_temp_c,
    required this.forecast_day_condition_text,
    required this.imageUrl,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
      return WeatherModel(
        locationName: json['location']['name'],
        lastUpdated: json['current']['last_updated'],
        temp_c: json['current']['temp_c'],
        condition_text: json['current']['condition']['text'],
        min_temp_c: json['forecast']['forecastday'][0]['day']['mintemp_c'],
        max_temp_c: json['forecast']['forecastday'][0]['day']['maxtemp_c'],
        forecast_day_condition_text: json['forecast']['forecastday'][0]['day']['condition']['text'],
        imageUrl: json['current']['condition']['icon'],
      );
    }

}