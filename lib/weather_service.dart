import 'dart:convert';
import 'package:http/http.dart' as http;
import 'weather_model1.dart';

class WeatherService {
  final String apiKey = '528adc75caff484b0e4c158905badf32'; // Replace with your OpenWeatherMap API key

  Future<Weather> fetchWeather(String cityName) async {
    final url = Uri.parse(
      'https://api.openweathermap.org/data/2.5/weather?q=$cityName&appid=$apiKey&units=metric',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      return Weather.fromJson(json);
    } else {
      throw Exception('Failed to load weather');
    }
  }
}
