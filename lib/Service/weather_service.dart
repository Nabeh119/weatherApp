import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:test_me/Model/weather_model.dart';

class WeatherService {
  Future<WeatherModel?> getweather({required cityName}) async {
    WeatherModel? weatherData;
    try {
      String baseurl = 'http://api.weatherapi.com/v1';
      String apiKey = 'e053cca96faa4044973124038250910';
      Uri url = Uri.parse(
          '$baseurl/forecast.json?key=$apiKey&q=$cityName&days=7&aqi=no&alerts=no');

      http.Response response = await http.get(url);

      Map<String, dynamic> data = jsonDecode(response.body);

      weatherData = WeatherModel.fromJson(data);
    } catch (e) {
      print(e);
    }

    return weatherData;
  }
}
