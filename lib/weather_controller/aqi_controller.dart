import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:weather_app/models/aqi_model.dart';
import 'api_controller.dart';

class AqiController extends GetxController {
  RxBool loadData = false.obs;
  var aqiData = Rxn<AqiResponse>();



  // ✅ Fetch current AQI by lat/lon
  Future<void> fetchData() async {
    final apiController = Get.find<ApiController>();

    String url =
        "http://api.openweathermap.org/data/2.5/air_pollution?lat=${apiController.lat.value}&lon=${apiController.long.value}&appid=115e4672319793bbd5ca0de5375776ea";

    loadData.value = true;

    try {
      var response = await http.get(Uri.parse(url));
      Map<String, dynamic> aqiList = jsonDecode(response.body);

      aqiData.value = AqiResponse.fromJson(aqiList);
      loadData.value = false;
      print(response.body);
    } catch (e) {
      loadData.value = false;
      print("Failed to fetch AQI: $e");
    }
  }
}
