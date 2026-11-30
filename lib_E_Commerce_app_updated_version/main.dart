import 'package:first_flutter_app/Core/Cache/Cache_Helper.dart';
import 'package:first_flutter_app/Providers/Auth_Provider.dart';
import 'package:first_flutter_app/Providers/Cart_Provider.dart';
import 'package:first_flutter_app/Providers/Shopping_Provider.dart';
import 'package:first_flutter_app/Screens/Register_Screen.dart';
import 'package:flutter/material.dart';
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
        ChangeNotifierProvider(create: (context) => CartProvider(),)
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "E_Commerce_App",
        home: RegisterScreen(),
      ),
    );
  }
}
