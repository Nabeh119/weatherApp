import 'package:flutter/material.dart';

class WeatherModel {
  String date;
  double temp;
  double maxTemp;
  double minTemp;
  String WeatherStateName;

  WeatherModel({
    required this.date,
    required this.temp,
    required this.maxTemp,
    required this.minTemp,
    required this.WeatherStateName,
  });

  factory WeatherModel.fromJson(dynamic data) {
    var jsonData = data['forecast']['forecastday'][0]['day'];

    return WeatherModel(
      date: data['location']['localtime'],
      temp: jsonData['avgtemp_c'],
      maxTemp: jsonData['maxtemp_c'],
      minTemp: jsonData['mintemp_c'],
      WeatherStateName: jsonData['condition']['text'],
    );
  }

  String getImage() {
    if (WeatherStateName == 'Clear' || WeatherStateName == 'Light Cloud') {
      return 'lib/assets/clear.png';
    } else if (WeatherStateName == 'Sleet' ||
        WeatherStateName == 'Snow' ||
        WeatherStateName == 'Hail') {
      return 'lib/assets/snow.png';
    } else if (WeatherStateName == 'Heavy Cloud') {
      return 'lib/assets/cloudy.png';
    } else if (WeatherStateName == 'Light Rain' ||
        WeatherStateName == 'Heavy Rain' ||
        WeatherStateName == 'Showers' ||
        WeatherStateName == 'Patchy rain nearby') {
      return 'lib/assets/rainy.png';
    } else if (WeatherStateName == 'Thunderstorm' ||
        WeatherStateName == 'Thunder') {
      return 'lib/assets/thunderstorm.png';
    } else {
      return 'lib/assets/clear.png'; // ← اللون الافتراضي لأي حالة غير متوقعة
    }
  }

  MaterialColor getThemeColor() {
    if (WeatherStateName == 'Clear' ||
        WeatherStateName == 'Light Cloud' ||
        WeatherStateName == 'Sunny') {
      return Colors.orange;
    } else if (WeatherStateName == 'Sleet' ||
        WeatherStateName == 'Snow' ||
        WeatherStateName == 'Hail') {
      return Colors.blue;
    } else if (WeatherStateName == 'Heavy Cloud') {
      return Colors.blueGrey;
    } else if (WeatherStateName == 'Light Rain' ||
        WeatherStateName == 'Heavy Rain' ||
        WeatherStateName == 'Showers') {
      return Colors.blue;
    } else if (WeatherStateName == 'Thunderstorm' ||
        WeatherStateName == 'Thunder') {
      return Colors.purple;
    } else {
      //Default
      return Colors.blue;
    }
  }

  @override
  String toString() {
    return 'WeatherModel(date: $date, temp: $temp°C, maxTemp: $maxTemp°C, '
        'minTemp: $minTemp°C, state: $WeatherStateName)';
  }
}
