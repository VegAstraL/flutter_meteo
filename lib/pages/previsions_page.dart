import 'package:flutter/material.dart';

class PrevisionsPage extends StatelessWidget {
  final Map<String, dynamic> meteo;
  const PrevisionsPage({super.key, required this.meteo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/fond.jpg'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.black.withOpacity(0.25),
              BlendMode.darken,
            ),
          ),
        ),
      ),
    );
  }
}
