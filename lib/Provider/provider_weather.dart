import 'package:flutter/material.dart';
import 'package:test_me/Model/weather_model.dart';
import 'package:test_me/Service/weather_service.dart';
import 'package:test_me/main.dart';

class ProviderWeather extends ChangeNotifier {
  WeatherModel? weatherData;
  String? cityName;
  void set(WeatherModel? weather) {
    weatherData = weather;
    notifyListeners();
  }

  WeatherModel? get() {
    return weatherData;
  }

  Future<void> fetchWeather() async {
    weatherData = await WeatherService().getweather(cityName: cityName);
    notifyListeners(); // أيضاً ضروري
  }

  // MaterialColor getThemeColor() {
  //   if (weatherData?.WeatherStateName == 'Clear' ||
  //       weatherData?.WeatherStateName == 'Light Cloud' ||
  //       weatherData?.WeatherStateName == 'Sunny') {
  //     return Colors.orange;
  //   } else if (weatherData?.WeatherStateName == 'Sleet' ||
  //       weatherData?.WeatherStateName == 'Snow' ||
  //       weatherData?.WeatherStateName == 'Hail') {
  //     return Colors.blue;
  //   } else if (weatherData?.WeatherStateName == 'Heavy Cloud') {
  //     return Colors.blueGrey;
  //   } else if (weatherData?.WeatherStateName == 'Light Rain' ||
  //       weatherData?.WeatherStateName == 'Heavy Rain' ||
  //       weatherData?.WeatherStateName == 'Showers') {
  //     return Colors.blue;
  //   } else if (weatherData?.WeatherStateName == 'Thunderstorm' ||
  //       weatherData?.WeatherStateName == 'Thunder') {
  //     return Colors.purple;
  //   } else {
  //     //Default
  //     return Colors.blue;
  //   }
  // }
}
