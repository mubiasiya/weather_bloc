

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class WeatherDataProvider {
  final apiKey = dotenv.env['WEATHER_API_KEY'] ;
  final String _baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  Future<String> getWeather(String cityName) async {
    final Uri url = Uri.parse(
      '$_baseUrl?q=$cityName&appid=$apiKey&units=metric',
    );
    try {
      final response = await http.get(url);

      return response.body;
    } catch (e) {
      throw e.toString();
    }
  }
}
