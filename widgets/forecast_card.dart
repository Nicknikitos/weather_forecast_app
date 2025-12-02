import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:my_weather/utils/weather_icons.dart';

class ForecastCard extends StatelessWidget {
  final Map<String, dynamic> data;

  const ForecastCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final temp = data['main']['temp'].toString();
    final description = data['weather'][0]['description'];

    DateTime dt = DateTime.parse(data['dt_txt']); // преобразуем строку в DateTime
    String formattedDate = DateFormat('d MMMM yyyy').format(dt); // "1 December 2025"

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.blue[100],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(formattedDate, style: const TextStyle(fontSize: 12)),
          const SizedBox(height: 10),
          getWeatherIcon(description),
          SizedBox(height: 5),
          Text("$temp °C", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 5),
          Text(description, style: const TextStyle(fontSize: 12), textAlign: TextAlign.center),
        ],
      ),
    );
  }
}