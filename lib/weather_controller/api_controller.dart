import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';
import 'package:weather_app/weather_controller/aqi_controller.dart';

class ApiController extends GetxController {

  RxList<String> searchHistory = <String>[].obs;
  TextEditingController searchController = TextEditingController();
  RxBool searchHistoryActive = true.obs;

  var lastCity = "".obs;

  RxBool loadData = false.obs;
  RxDouble lat = 0.0.obs;
  RxDouble long = 0.0.obs;

  var areaName = "".obs;

  var weatherData = Rxn<WeatherResponse>();

  @override
  void onInit() {
    getCurrentLocation();
    super.onInit();
  }

  void clearData(){
    var lastCity = "".obs;

     loadData.value = false;
     lat.value = 0.0;
    long.value = 0.0;
    searchHistory.value = <String>[].obs;
    searchController.clear();
      searchHistoryActive.value = true;
     areaName.value = "";

    weatherData = Rxn<WeatherResponse>();
  }

  // ✅ Get user current location
  Future<void> getCurrentLocation() async {
    // print("hello");
    searchController.clear();
    bool isEnabled = await Geolocator.isLocationServiceEnabled();
    if (!isEnabled) {
      await Geolocator.openLocationSettings();
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return;
    }
    try{
      Position posi = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
    }
    catch(e){
      print("failed to fetch location $e");
    }
    Position pos = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    lat.value = pos.latitude;
    long.value = pos.longitude;
    print(lat.value);
    print(long.value);

    // print(pos);

    // 🔥 GET ONLY AREA NAME (NO CITY)
    final url =
        "https://nominatim.openstreetmap.org/reverse?format=json&lat=${pos.latitude}&lon=${pos.longitude}";

    final response = await http.get(Uri.parse(url), headers: {
      "User-Agent": "Flutter-App",
    });

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      String area = data["address"]["suburb"] ??
          data["address"]["neighbourhood"] ??
          data["address"]["residential"] ??
          data["address"]["road"] ??
          "Unknown Area";

      // print("Current Area: $area");
      areaName.value = area;
    }


    await fetchData();
    // Fetch AQI after getting current location
    Get.find<AqiController>().fetchData();
  }


  // 🔍 Search a city → get lat/lon → fetch weather + AQI
  Future<void> searchCity(String city) async {
    if (city.isEmpty) return;

    try {
      lastCity.value = city;
      final url =
          "https://api.openweathermap.org/data/2.5/weather?q=$city&appid=115e4672319793bbd5ca0de5375776ea";

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);

        lat.value = data["coord"]["lat"];
        long.value = data["coord"]["lon"];

        await fetchData(); // update weather
        Get.find<AqiController>().fetchData(); // update AQI
      }
      // else {
      //   Text("No data", style: TextStyle(fontSize: 20, color: Colors.white),);
      // }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  // ✅ Fetch weather by lat/lon
  Future<void> fetchData() async {
    String url =
        "https://api.openweathermap.org/data/2.5/weather?lat=${lat.value}&lon=${long.value}&appid=115e4672319793bbd5ca0de5375776ea";

    loadData.value = true;
    try {
      var response = await http.get(Uri.parse(url));
      Map<String, dynamic> weatherList = jsonDecode(response.body);

      weatherData.value = WeatherResponse.fromJson(weatherList);
      lastCity.value=weatherData.value!.name;
      print(weatherData.value!.name);
      loadData.value = false;
    } catch (e) {
      loadData.value = false;
      print("Failed to fetch weather: $e");
    }
  }
  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}
