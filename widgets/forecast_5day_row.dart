import 'package:flutter/material.dart';
import 'forecast_card.dart';

class Forecast5DayRow extends StatelessWidget {
  final List<dynamic> forecast;

  const Forecast5DayRow({super.key, required this.forecast});

  @override
  Widget build(BuildContext context) {
    // Ограничиваем максимум 5 карточками
    final displayForecast = forecast.length > 5 ? forecast.sublist(0, 5) : forecast;

    return Row(
      children: displayForecast.map((data) {
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.all(4.0),
            child: ForecastCard(data: data),
          ),
        );
      }).toList(),
    );
  }
}