import 'package:flutter/material.dart';
import 'package:flutter_news_new_app/Providers/Weather_Provider.dart';
import 'package:flutter_news_new_app/Screens/Search_Screen.dart';
import 'package:flutter_news_new_app/Widgets/No_City_Widget.dart';
import 'package:flutter_news_new_app/Widgets/With_City_Widget.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather App'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SearchScreen()),
              );
            },
          ),
        ],
      ),
      body: Consumer<WeatherProvider>(
        builder: (context, weatherProvider, child) {
          final weatherModel = weatherProvider.weatherModel;

          if (weatherModel == null) {
            return const NoCityWidget();
          } else {
            return WithCityWidget();
          }
        },
      ),
    );
  }
}
