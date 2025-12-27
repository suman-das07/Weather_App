import 'package:flutter/cupertino.dart';
import 'package:lottie/lottie.dart';

Widget getWeatherImage(String condition) {
  switch (condition.toLowerCase()) {
  // ☀️ Clear
    case "clear":
    case "sunny":
    case "partly sunny":
    case "mostly sunny":
      return Lottie.asset("lotties/little sun.json",
        height: 200,
        width: 200
      );

  // ☁️ Clouds
    case "clouds":
    case "few clouds":
    case "scattered clouds":
    case "broken clouds":
    case "overcast clouds":
      return Lottie.asset("lotties/Weather-windy.json",
          height: 200,
          width: 200
      );

  // 🌧️ Rain
    case "rain":
    case "light rain":
    case "moderate rain":
    case "heavy intensity rain":
      return Lottie.asset("lotties/Rainy.json",
          height: 200,
          width: 200
      );

  // 🌦️ Drizzle
    case "drizzle":
    case "light intensity drizzle":
    case "heavy intensity drizzle":
      return Lottie.asset("lotties/weather icon drizzle.json",
          height: 200,
          width: 200
      );

  // ⛈ Thunderstorm
    case "thunderstorm":
    case "thunderstorm with light rain":
    case "thunderstorm with heavy rain":
      return Lottie.asset("lotties/Thunderstorm.json",
          height: 200,
          width: 200
      );

  // ❄️ Snow
    case "snow":
    case "light snow":
    case "heavy snow":
    case "sleet":
    case "rain and snow":
      return Lottie.asset("lotties/Weather-snow sunny.json",
          height: 200,
          width: 200
      );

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
      return Lottie.asset("lotties/mist.json",
          height: 200,
          width: 200
      );

  // 🔙 Default fallback
    default:
      return Lottie.asset("lotties/Lonely 404.json",
          height: 200,
          width: 200
      );
  }
}
