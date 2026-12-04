import 'package:flutter/material.dart';
import 'package:flutter_meteo/services/meteo_api.dart';
import 'package:flutter_meteo/pages/navigation_page.dart';

void main() async {
  final meteo = await recupererMeteo();
  runApp(MeteoApp(meteo: meteo));
}

class MeteoApp extends StatelessWidget {
  final Map<String, dynamic> meteo;
  const MeteoApp({super.key, required this.meteo});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NavigationPage(meteo: meteo),
    );
  }
}


