import 'dart:ui';

import 'package:flutter/material.dart';

Color getWeatherColor(String condition) {
  switch (condition.toLowerCase()) {
  // ☀️ Clear
    case "clear":
    case "sunny":
    case "partly sunny":
    case "mostly sunny":
      return const Color(0xffFFD400);

  // ☁️ Clouds
    case "clouds":
    case "few clouds":
    case "scattered clouds":
    case "broken clouds":
    case "overcast clouds":
      return const Color(0xFFB0BEC5);
  // 🌧️ Rain
    case "rain":
    case "light rain":
    case "moderate rain":
    case "heavy intensity rain":
      return const Color(0xFF90CAF9);

  // 🌦️ Drizzle
    case "drizzle":
    case "light intensity drizzle":
    case "heavy intensity drizzle":
      return const Color(0xFF81D4FA);

  // ⛈ Thunderstorm
    case "thunderstorm":
    case "thunderstorm with light rain":
    case "thunderstorm with heavy rain":
      return const Color(0xFF616161);

  // ❄️ Snow
    case "snow":
    case "light snow":
    case "heavy snow":
    case "sleet":
    case "rain and snow":
      return const Color(0xFFE1F5FE);

  // 🌫 Atmosphere (fog/mist)
    case "mist":
    case "fog":
    case "haze":
    case "smoke":
    case "dust":
    case "sand":
    case "ash":
    case "squall":
    case "tornado":
      return const Color(0xFFCFD8DC);

  // 🔙 Default fallback
    default:
      return const Color(0xFFE0E0E0);
  }
}
