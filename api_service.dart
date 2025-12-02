import 'dart:convert';
import 'package:http/http.dart' as http;

const String apiKey = '7f3926c0178453580ac73433e7106e7b';

Future<Map<String, dynamic>> fetchCurrentWeather(String city) async {
  final url = Uri.parse(
      "https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric");

  final response = await http.get(url);

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    return data;
  } else {
    throw Exception('Problem with getting Info');
  }
}

Future<Map<String, dynamic>> fetch5DayForecast(String city) async {
  final url = Uri.parse(
      "https://api.openweathermap.org/data/2.5/forecast?q=$city&appid=$apiKey&units=metric");

  final response = await http.get(url);

  if (response.statusCode == 200) {
    return jsonDecode(response.body);
  } else {
    throw Exception('Failed to load 5-day forecast');
  }
}
