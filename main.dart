import 'package:flutter/material.dart';
import 'package:my_weather/widgets/current_weather_card.dart';
import 'package:my_weather/widgets/header.dart';
import 'api_service.dart';
import 'city_screen.dart';

void main() {
  runApp(const MaterialApp(
    home: CityInputScreen(),
  ));
}
