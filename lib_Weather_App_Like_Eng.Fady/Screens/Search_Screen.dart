import 'package:flutter/material.dart';
import 'package:flutter_news_new_app/Providers/Weather_Provider.dart';
import 'package:provider/provider.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search a city'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Enter a city',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              suffixIcon: const Icon(Icons.search),
            ),
            onSubmitted: (value) async {
              if (value != '') {
                await context.read<WeatherProvider>().searchWeather(value);
                if (context.mounted) {
                  Navigator.pop(context);
                }
              }
            },
          ),
        ),
      ),
    );
  }
}
