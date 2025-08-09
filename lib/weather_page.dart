import 'package:flutter/material.dart';
import 'forcast_card.dart';

class WeatherPage extends StatefulWidget {
  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  final ScrollController _scrollController = ScrollController();

  // Dummy forecast data
  List<Map<String, dynamic>> forecast = [
    {"day": "Mon", "temp": "19°C", "icon": Icons.cloud},
    {"day": "Tue", "temp": "18°C", "icon": Icons.cloud},
    {"day": "Wed", "temp": "18°C", "icon": Icons.cloud},
    {"day": "Thu", "temp": "19°C", "icon": Icons.sunny},
    {"day": "Fri", "temp": "21°C", "icon": Icons.cloud},
    {"day": "Sat", "temp": "20°C", "icon": Icons.sunny},
    {"day": "Sun", "temp": "22°C", "icon": Icons.cloud},
  ];

  void scrollLeft() {
    _scrollController.animateTo(
      _scrollController.offset - 100,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void scrollRight() {
    _scrollController.animateTo(
      _scrollController.offset + 100,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Remove backgroundColor here, use gradient Container instead
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF3E2D8F),
              Color(0xFF9D52AC).withOpacity(0.7),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 10),
                Text(
                  "North America",
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
                Text(
                  "Max: 24°   Min: 18°",
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
                SizedBox(height: 20),
                Text(
                  "7-Days Forecasts",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
                SizedBox(height: 10),

                // Forecast Row with Arrows
                Row(
                  children: [
                    IconButton(
                      icon: Icon(Icons.arrow_left, color: Colors.white, size: 30),
                      onPressed: scrollLeft,
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        controller: _scrollController,
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: forecast.map((dayData) {
                            return ForecastCard(
                              temp: dayData["temp"],
                              icon: dayData["icon"],
                              day: dayData["day"],
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.arrow_right, color: Colors.white, size: 30),
                      onPressed: scrollRight,
                    ),
                  ],
                ),

                SizedBox(height: 20),

                // Air Quality Card
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.pinkAccent, Colors.purple],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("AIR QUALITY",
                          style: TextStyle(color: Colors.white70, fontSize: 14)),
                      SizedBox(height: 8),
                      Text(
                        "3 - Low Health Risk",
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                      SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text("See more", style: TextStyle(color: Colors.white)),
                          Icon(Icons.arrow_forward_ios, color: Colors.white, size: 14)
                        ],
                      )
                    ],
                  ),
                ),

                SizedBox(height: 20),

                // Sunrise & UV Index Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white24,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          children: [
                            Text("SUNRISE",
                                style: TextStyle(color: Colors.white70, fontSize: 14)),
                            SizedBox(height: 4),
                            Text("5:28 AM",
                                style: TextStyle(color: Colors.white, fontSize: 18)),
                            Text("Sunset: 7:25PM",
                                style: TextStyle(color: Colors.white70, fontSize: 12)),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white24,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          children: [
                            Text("UV INDEX",
                                style: TextStyle(color: Colors.white70, fontSize: 14)),
                            SizedBox(height: 4),
                            Text("4 Moderate",
                                style: TextStyle(color: Colors.white, fontSize: 18)),
                          ],
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
