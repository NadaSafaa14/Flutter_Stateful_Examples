import 'package:flutter/material.dart';
import 'package:flutter_news_new_app/Providers/Weather_Provider.dart';
import 'package:provider/provider.dart';

class WithCityWidget extends StatelessWidget {
  const WithCityWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final weatherModel = context.watch<WeatherProvider>().weatherModel!;

    bool isSunny = weatherModel.condition_text.toLowerCase().contains('sunny');

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isSunny
              ? [Colors.orange, Colors.white]
              : [Colors.blue, Colors.white],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.location_pin),
              Text(
                'City: ${weatherModel.locationName}',
                style: const TextStyle(fontSize: 18),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Last Updated At : ${weatherModel.lastUpdated}',
            style: const TextStyle(fontSize: 18),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Icon(
              //   isSunny ? Icons.wb_sunny : Icons.cloud,
              //   color: isSunny ? Colors.yellow : Colors.grey,
              //   size: 40,
              // ),
              Image.network(
                'https:${weatherModel.imageUrl}',
                width: 40,
                height: 40,
              ),
              Text(
                '${weatherModel.temp_c}°C',
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Column(
                children: [
                  Text(
                    'Max Temp: ${weatherModel.max_temp_c}°C',
                    style: const TextStyle(fontSize: 16),
                  ),
                  Text(
                    'Min Temp: ${weatherModel.min_temp_c}°C',
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            weatherModel.condition_text,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
