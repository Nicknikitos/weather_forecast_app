import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:my_weather/utils/weather_icons.dart';

class CurrentWeatherCard extends StatelessWidget {
  final Map<String, dynamic> data;

  const CurrentWeatherCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final temp = data['main']?['temp']?.toString() ?? '--';
    final description = data['weather'] != null && data['weather'].isNotEmpty ? data['weather'][0]['main'] ?? '' : '';
    final today = DateTime.now();
    final formattedDate = DateFormat('dd MMMM yyyy').format(today);

    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16)
      ),
      child: Container(
        width: 320,
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              formattedDate, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 10),
            getWeatherIcon(description),
            const SizedBox(height: 10),
            Text("$temp°C", style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.water_drop, size: 18),
                SizedBox(width: 8),
                Text(description),
              ],
            )
          ],
        ),
      ),
    );
  }
}
