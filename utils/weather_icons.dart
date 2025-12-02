import 'package:flutter/material.dart';

Widget getWeatherIcon(String description, {double size = 30}) {
  switch (description.toLowerCase()) {
    case 'clear sky':
      return Icon(Icons.wb_sunny, color: Colors.yellow, size: size);
    case 'few clouds':
      return Icon(Icons.cloud, color: Colors.grey, size: size);
    case 'scattered clouds':
    case 'broken clouds':
      return Icon(Icons.cloud_queue, color: Colors.grey, size: size);
    case 'rain':
    case 'shower rain':
      return Icon(Icons.grain, color: Colors.blue, size: size);
    case 'thunderstorm':
      return Icon(Icons.flash_on, color: Colors.yellowAccent, size: size);
    case 'snow':
      return Icon(Icons.ac_unit, color: Colors.lightBlueAccent, size: size);
    case 'mist':
      return Icon(Icons.blur_on, color: Colors.grey, size: size);
    default:
      return Icon(Icons.wb_cloudy, color: Colors.grey, size: size);
  }
}