import 'dart:convert';

import 'package:weather_app/data/data_provider/weather_data_provider.dart';
import 'package:weather_app/models/weather_model.dart';

class WeatherRepository {
  final WeatherDataProvider weatherdataprovider;

  WeatherRepository({required this.weatherdataprovider});

  Future<WeatherModel> getWeather() async {
    try {
      String cityName = 'Kozhikode';

      final weatherData = await weatherdataprovider.getWeather(cityName);
      final data = jsonDecode(weatherData);
      print(data);

      if (data['cod'] != 200) {
        throw 'An unexpented Error';
      }
      return WeatherModel.fromMap(data);
    } catch (e) {
      print(e.toString());
      throw e.toString();
    }
  }
}
