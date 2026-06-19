import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:http/http.dart'as http;

class WeatherService {
  static const String apiKey = '8773fc6e65eed7d11acb98a5c3ab5964';
  static Future<Map<String,dynamic>?> getwWather(String cityName)async {
    try {
      final url =
          "https://api.openweathermap.org/data/2.5/weather?q=$cityName&appid=$apiKey&units=metric";
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        debugPrint(response.body);
        return jsonDecode(response.body);
      } else {
        return null;
      }
    } catch (e) {
      debugPrint('Failed to fetch api');
      return null;
    }
  }

  }

