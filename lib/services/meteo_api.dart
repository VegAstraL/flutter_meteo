import 'dart:convert';

import 'package:http/http.dart' as http;

Future<Map<String, dynamic>> recupererMeteo() async {
  final url = Uri.parse(
    'https://api.open-meteo.com/v1/forecast?latitude=50.78&longitude=3.13&current=temperature_2m,relative_humidity_2m,apparent_temperature,weather_code,wind_speed_10m,is_day&daily=sunrise,sunset&hourly=temperature_2m,weather_code,precipitation_probability,is_day&timezone=auto',
  );
  final reponse = await http.get(url);
  final donnees = jsonDecode(reponse.body);
  return donnees;
}