import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weather_app/home_ui/hero_page.dart';
import 'package:weather_app/weather_controller/api_controller.dart';
import 'package:weather_app/weather_controller/aqi_controller.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(ApiController());
  Get.put(AqiController());
  runApp(WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // theme: ThemeData.light(),
      // darkTheme: ThemeData.dark(),
      // themeMode: ThemeMode.dark,
      home: HeroPage(),
    );
  }
}
