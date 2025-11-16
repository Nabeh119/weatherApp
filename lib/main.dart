import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_me/Provider/provider_weather.dart';
import 'package:test_me/Screen/home_page.dart';

void main() {
  runApp(ChangeNotifierProvider(
      create: (context) {
        return ProviderWeather();
      },
      child: MyApp()));
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<ProviderWeather>(
      builder: (context, provider, child) {
        return MaterialApp(
          theme: ThemeData(
            primarySwatch:
                Provider.of<ProviderWeather>(context).weatherData == null
                    ? Colors.blue
                    : Provider.of<ProviderWeather>(context)
                        .weatherData!
                        .getThemeColor(),
          ),
          debugShowCheckedModeBanner: false,
          home: HomePage(),
        );
      },
    );
  }
}
