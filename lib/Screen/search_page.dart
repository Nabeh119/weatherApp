import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_me/Model/weather_model.dart';
import 'package:test_me/Provider/provider_weather.dart';
import 'package:test_me/Service/weather_service.dart';

// ignore: must_be_immutable
class SearchPage extends StatefulWidget {
  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  //VoidCallback? updatUi;
  String? cityName;

  String? weatherData;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange,
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: Text('Search a City'),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: TextField(
            onChanged: (data) {
              cityName = data;
            },
            onSubmitted: (data) async {
              cityName = data;

              WeatherService service = WeatherService();

              WeatherModel? weather =
                  await service.getweather(cityName: cityName!);
              Provider.of<ProviderWeather>(context, listen: false).weatherData =
                  weather;
              Provider.of<ProviderWeather>(context, listen: false).cityName =
                  cityName;
              Navigator.pop(context);
              // updatUi!();
            },
            decoration: InputDecoration(
              contentPadding:
                  EdgeInsets.symmetric(vertical: 32, horizontal: 24),
              suffixIcon: GestureDetector(
                  onTap: () async {
                    WeatherService service = WeatherService();

                    WeatherModel? weather =
                        await service.getweather(cityName: cityName!);
                    Provider.of<ProviderWeather>(context, listen: false)
                        .weatherData = weather;
                    Provider.of<ProviderWeather>(context, listen: false)
                        .cityName = cityName;
                    Navigator.pop(context);
                  },
                  child: Icon(Icons.search)),
              label: Text('search'),
              hintText: 'Enter a City',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
