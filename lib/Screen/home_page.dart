import 'package:flutter/material.dart';
import 'package:test_me/Model/weather_model.dart';
import 'package:test_me/Provider/provider_weather.dart';
import 'package:test_me/Screen/search_page.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // void updateUi() {
  //   setState(() {});
  // }
  WeatherModel? weatherData;
  @override
  Widget build(BuildContext context) {
    weatherData =
        Provider.of<ProviderWeather>(context, listen: true).weatherData;
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (Buildcontext) {
                return SearchPage();
                // updatUi: updateUi,
              }));
            },
            icon: Icon(Icons.search),
          ),
        ],
        backgroundColor: weatherData?.getThemeColor() ?? Colors.blue,
        title: Text('WeatherApp'),
      ),
      body: weatherData == null
          ? Center(
              child: Text('Weather is not found😢🔍'),
            )
          : Center(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      weatherData!.getThemeColor(),
                      weatherData!.getThemeColor()[300]!,
                      weatherData!.getThemeColor()[100]!,
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      children: [
                        Text(
                          Provider.of<ProviderWeather>(context).cityName!,
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Updated at : ${weatherData!.date}',
                              style: TextStyle(
                                fontSize: 22,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 92,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Image.asset(weatherData!.getImage()),
                            Text(
                              weatherData!.temp.toInt().toString(),
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Column(
                              children: [
                                Text(
                                    'maxTemp: ${weatherData!.maxTemp.toInt()}'),
                                Text(
                                    'minTemp: ${weatherData!.minTemp.toInt()}'),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 92,
                        ),
                        //Spacer(flex: 2),
                        Text(
                          weatherData?.WeatherStateName ?? ' ',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
