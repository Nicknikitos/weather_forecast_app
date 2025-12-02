import 'package:flutter/material.dart';
import 'package:my_weather/widgets/header.dart';
import 'api_service.dart';
import 'widgets/current_weather_card.dart';
import 'widgets/forecast_5day_row.dart';

class WeatherScreen extends StatefulWidget {
  final String city;

  const WeatherScreen({super.key, required this.city});

  @override
  _WeatherScreenState createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  Map<String, dynamic>? weatherData;
  List<dynamic> forecastList = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadWeather();
  }

  Future<void> loadWeather() async {
    try {
      final data = await fetchCurrentWeather(widget.city);

      final forecastData = await fetch5DayForecast(widget.city);
      debugPrint(data.toString());

      List<dynamic> filteredForecast = [];
      if (forecastData['list'] != null) {
        filteredForecast = (forecastData['list'] as List)
            .where((item) => item['dt_txt'].toString().contains('12:00:00'))
            .toList();
      }

      setState(() {
        weatherData = data;
        forecastList = filteredForecast;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        weatherData = null;
        isLoading = false;
      });
      print("❌ Error fetching weather: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          WeatherHeader(widget.city),
          Expanded(
            child: Center(
              child: isLoading
                  ? const CircularProgressIndicator()
                  : weatherData == null
                  ? const Text('Failed to load weather')
                  : Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  CurrentWeatherCard(data: weatherData!),
                  const SizedBox(height: 20),
                  forecastList.isEmpty
                      ? const SizedBox()
                      : Forecast5DayRow(forecast: forecastList),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}