import 'package:flutter/material.dart';
import 'package:flutter_news_new_app/Providers/Weather_Provider.dart';
import 'package:flutter_news_new_app/Screens/Home_Screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => WeatherProvider()),
      ],
      child: MaterialApp(
        home: const HomeScreen(),
        debugShowCheckedModeBanner: false,
        title: "Weather App",
      ),
    );
  }
}
