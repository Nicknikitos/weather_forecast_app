
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Widget WeatherHeader(String cityName) {
  String cityTitle = cityName[0].toUpperCase() + cityName.substring(1);

  return Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        colors: [
          Color(0xFF87CEFA),
          Color(0xFF00BFFF),
        ],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ),
    ),
    child: Row(
      children: [
        Icon(
          Icons.wb_sunny,
          color: Colors.yellow,
          size: 60,
        ),
        SizedBox(width: 15),
        Text(
          cityTitle,
          style: TextStyle(
            fontSize: 32,
            color: Colors.white,
            fontWeight: FontWeight.bold,
            shadows: [
              Shadow(
                color: Colors.black26,
                blurRadius: 5,
                offset: Offset(2, 2),
              )
            ]
          ),
        )
      ],
    ),
  );
}