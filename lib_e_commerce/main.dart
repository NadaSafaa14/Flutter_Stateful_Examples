import 'package:flutter/material.dart';
import 'package:flutter_e_commerce_app/Providers/Auth_Provider.dart';
import 'package:flutter_e_commerce_app/Providers/Shopping_Provider.dart';
import 'package:flutter_e_commerce_app/SharedPreferences/Cache_Helper.dart';
import 'package:flutter_e_commerce_app/Views/Register_Screen.dart';
import 'package:provider/provider.dart';

void main() async {
    WidgetsFlutterBinding.ensureInitialized();
  await CacheHelper.init();
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider()),
        ChangeNotifierProvider(create: (context) => ShoppingProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "E_Commerce_App",
        home: RegisterScreen(),
      ),
    );
  }
}
