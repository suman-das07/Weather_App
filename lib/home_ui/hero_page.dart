import 'package:advanced_search/advanced_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/weather_color_function.dart';
import 'package:weather_app/weather_controller/api_controller.dart';
import 'package:weather_app/weather_controller/aqi_controller.dart';
import 'package:intl/intl.dart';
import 'package:weather_app/weather_icon_function.dart';
import '../aqi_color_function.dart';
import '../models/aqi_model.dart';

class HeroPage extends StatelessWidget {
  HeroPage({super.key});
  final ApiController apiController = Get.put(ApiController());
  final AqiController aqiController = Get.put(AqiController());
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    String formatDate() {
      DateTime date = DateTime.now();
      return DateFormat("d-M-yyyy").format(date);
    }

    String days = DateFormat('EEEE').format(DateTime.now());
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  SizedBox(
                    height: size.height*0.74,
                    width: size.width,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 15,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Container(
                          width: 320,
                          decoration: BoxDecoration(
                            color: Color(0xff232B2B),
                            borderRadius: BorderRadius.circular(50),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.5),
                                offset: const Offset(10, 10),
                                blurRadius: 20,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            child: TextField(
                              controller: apiController.searchController,
                              style: TextStyle(
                                color: Colors.white,
                                fontFamily: "Poppins",
                                fontSize: 20,
                              ),
                              // 🔍 Live Search
                              onChanged: (value) async {
                                if (value.trim().length > 2) {
                                  await apiController.searchCity(value.trim());
                                }
                              },
                              // onTap: (){
                              //   apiController.searchHistoryActive.value=true;
                              // },
                              decoration: InputDecoration(
                                prefixIcon: Icon(
                                  Icons.search_rounded,
                                  color: Colors.white,
                                  size: 33,
                                ),
                                hintText: "Search City",
                                hintStyle: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                ),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    top: 55,
                    left: 3,
                    right: 3,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 20,
                      ),
                      child: Column(
                        children: [
                          Obx(() {
                            if (apiController.weatherData.value == null) {
                              return Text("No data");
                            }
                            if (apiController.loadData.value) {
                              return CircularProgressIndicator();
                            }
                            WeatherResponse? output =
                                apiController.weatherData.value;
                            AqiResponse? aqiOutput = aqiController.aqiData.value;

                            if (aqiController.aqiData.value == null ||
                                aqiController.aqiData.value!.list.isEmpty) {
                              return Text("No data");
                            }

                            return Padding(
                              padding: const EdgeInsets.only(top: 30),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: getWeatherColor(
                                    "${output!.weather[0].main}",
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 5,
                                        horizontal: 10,
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                        children: [
                                          Column(
                                            crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "${apiController.lastCity.value}",
                                                style: TextStyle(
                                                  fontFamily: "Poppins",
                                                  fontSize: 20,
                                                  color: Colors.black,
                                                ),
                                              ),
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                  top: 5,
                                                ),
                                                child: Text(
                                                  "${apiController.areaName.value}",
                                                  style: TextStyle(
                                                    fontFamily: "Poppins",
                                                    fontSize: 18,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),

                                          // SizedBox(width: 30),
                                          Container(
                                            decoration: BoxDecoration(
                                              color: Color(0xff232B2B),
                                              borderRadius: BorderRadius.circular(
                                                50,
                                              ),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.black.withOpacity(
                                                    0.5,
                                                  ),
                                                  offset: const Offset(5, 10),
                                                  blurRadius: 20,
                                                  spreadRadius: 1,
                                                ),
                                              ],
                                            ),
                                            child: Padding(
                                              padding: const EdgeInsets.all(10.0),
                                              child: GestureDetector(
                                                onTap: () async {
                                                  apiController.clearData();
                                                  print("clicked");
                                                  await apiController
                                                      .getCurrentLocation();
                                                  // await apiController.searchCity(output.name);

                                                  // await apiController.fetchData();
                                                },
                                                child: Icon(
                                                  Icons.refresh_rounded,
                                                  size: 22,
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    // SizedBox(height: 8),
                                    getWeatherImage(output.weather[0].main),
                                    // SizedBox(height: 20),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 40,
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            "${(output.main.temp - 273.15).toStringAsFixed(0)}°C" +
                                                " | ",
                                            style: TextStyle(
                                              fontFamily: "Poppins",
                                              fontSize: 50,
                                            ),
                                          ),
                                          SizedBox(
                                            width: 114,
                                            child: Text(
                                              //Status of weather
                                              "${output.weather[0].description}",
                                              style: TextStyle(
                                                fontFamily: "Poppins",
                                                fontSize: 22,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    Text(
                                      "${formatDate()} | ${days}",
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontFamily: "Poppins",
                                      ),
                                    ),
                                    SizedBox(height: 20),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 20,
                                        vertical: 5,
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        children: [
                                          Column(
                                            children: [
                                              Image(
                                                height: 40,
                                                image: AssetImage(
                                                  "images/wind.png",
                                                ),
                                              ),
                                              SizedBox(height: 8),
                                              Text(
                                                "${output.wind.speed} " + "km/h",
                                                style: TextStyle(
                                                  fontFamily: "Poppins",
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              SizedBox(height: 8),
                                              Text(
                                                "Wind",
                                                style: TextStyle(
                                                  fontFamily: "Poppins",
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Column(
                                            children: [
                                              Image(
                                                height: 40,
                                                image: AssetImage(
                                                  "images/humidity.png",
                                                ),
                                              ),
                                              SizedBox(height: 8),
                                              Text(
                                                "${output.main.humidity}" + "%",
                                                style: TextStyle(
                                                  fontFamily: "Poppins",
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              SizedBox(height: 8),
                                              Text(
                                                "Humidity",
                                                style: TextStyle(
                                                  fontFamily: "Poppins",
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Column(
                                            children: [
                                              Image(
                                                height: 40,
                                                image: AssetImage(
                                                  "images/visibility.png",
                                                ),
                                              ),
                                              SizedBox(height: 8),
                                              Text(
                                                "${((output.visibility / 10000) * 100).toStringAsFixed(0)}%",
                                                style: TextStyle(
                                                  fontFamily: "Poppins",
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              SizedBox(height: 8),
                                              Text(
                                                "Visibility",
                                                style: TextStyle(
                                                  fontFamily: "Poppins",
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Column(
                                            children: [
                                              Image(
                                                height: 40,
                                                image: AssetImage("images/aqi.png"),
                                              ),
                                              SizedBox(height: 8),
                                              Row(
                                                children: [
                                                  Text(
                                                    "${aqiOutput!.list[0].main.aqi}",
                                                    style: TextStyle(
                                                      fontFamily: "Poppins",
                                                      fontSize: 15,
                                                      fontWeight: FontWeight.bold,
                                                    ),
                                                  ),
                                                  SizedBox(width: 5),
                                                  Container(
                                                    padding: EdgeInsets.all(8),
                                                    decoration: BoxDecoration(
                                                      color: getAqiColor(
                                                        aqiOutput.list[0].main.aqi,
                                                      ),
                                                      borderRadius:
                                                      BorderRadius.circular(10),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              SizedBox(height: 10),
                                              Text(
                                                "AQI",
                                                style: TextStyle(
                                                  fontFamily: "Poppins",
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }),
                          SizedBox(height: 10),
                        ],
                      ),
                    ),
                  ),

                ],
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Today",
                          style: TextStyle(fontFamily: "Poppins", fontSize: 20),
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    Obx(() {
                      if (apiController.weatherData.value == null)
                        return Text("No data");
                      WeatherResponse? output = apiController.weatherData.value;

                      return Container(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              // Feels Like card
                              Container(
                                decoration: BoxDecoration(
                                  color: Color(0xff232B2B),
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.5),
                                      offset: const Offset(10, 10),
                                      blurRadius: 15,
                                    ),
                                  ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(15.0),
                                  child: Column(
                                    children: [
                                      Image(
                                        height: 50,
                                        color: Colors.white,
                                        image: AssetImage(
                                          "images/feels_like.png",
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        "${(output!.main.feelsLike - 273.15).toStringAsFixed(0)}°C",
                                        style: TextStyle(
                                          fontFamily: "Poppins",
                                          fontSize: 15,
                                          color: Colors.white,
                                        ),
                                      ),
                                      SizedBox(height: 6),
                                      Text(
                                        "Feels Like",
                                        style: TextStyle(
                                          fontFamily: "Poppins",
                                          fontSize: 16,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(width: 20),
                              // Min Temp card
                              Container(
                                decoration: BoxDecoration(
                                  color: Color(0xff232B2B),
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.5),
                                      offset: const Offset(10, 10),
                                      blurRadius: 15,
                                    ),
                                  ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(15.0),
                                  child: Column(
                                    children: [
                                      Image(
                                        height: 50,
                                        color: Colors.white,
                                        image: AssetImage("images/min_temp.png"),
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        "${(output.main.tempMin - 273.15).toStringAsFixed(0)}°C",
                                        style: TextStyle(
                                          fontFamily: "Poppins",
                                          fontSize: 15,
                                          color: Colors.white,
                                        ),
                                      ),
                                      SizedBox(height: 6),
                                      Text(
                                        "Minimum",
                                        style: TextStyle(
                                          fontFamily: "Poppins",
                                          fontSize: 16,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(width: 20),
                              // Max Temp card
                              Container(
                                decoration: BoxDecoration(
                                  color: Color(0xff232B2B),
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.5),
                                      offset: const Offset(10, 10),
                                      blurRadius: 10,
                                    ),
                                  ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(15.0),
                                  child: Column(
                                    children: [
                                      Image(
                                        height: 50,
                                        color: Colors.white,
                                        image: AssetImage("images/min_temp.png"),
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        "${(output.main.tempMax - 273.15).toStringAsFixed(1)}°C",
                                        style: TextStyle(
                                          fontFamily: "Poppins",
                                          fontSize: 15,
                                          color: Colors.white,
                                        ),
                                      ),
                                      SizedBox(height: 6),
                                      Text(
                                        "Maximum",
                                        style: TextStyle(
                                          fontFamily: "Poppins",
                                          fontSize: 16,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              //Pressure
                              SizedBox(width: 20),
                              Container(
                                decoration: BoxDecoration(
                                  color: Color(0xff232B2B),
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.5),
                                      offset: const Offset(10, 10),
                                      blurRadius: 10,
                                    ),
                                  ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(15.0),
                                  child: Column(
                                    children: [
                                      Image(
                                        height: 50,
                                        color: Colors.white,
                                        image: AssetImage("images/min_temp.png"),
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        "${output.main.pressure}" + " hPa",
                                        style: TextStyle(
                                          fontFamily: "Poppins",
                                          fontSize: 15,
                                          color: Colors.white,
                                        ),
                                      ),
                                      SizedBox(height: 6),
                                      Text(
                                        "Pressure",
                                        style: TextStyle(
                                          fontFamily: "Poppins",
                                          fontSize: 16,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),


                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
