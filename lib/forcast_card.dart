import 'package:flutter/material.dart';

class ForecastCard extends StatelessWidget {
  final String temp;
  final IconData icon;
  final String day;

  ForecastCard({required this.temp, required this.icon, required this.day});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 8),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.deepPurpleAccent,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(temp, style: TextStyle(color: Colors.white, fontSize: 16)),
          Icon(icon, color: Colors.white),
          Text(day, style: TextStyle(color: Colors.white, fontSize: 14)),
        ],
      ),
    );
  }
}
