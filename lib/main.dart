import 'package:flutter/material.dart';

import 'dart:convert';

import 'package:http/http.dart' as http;

void main() async {
  final meteo = await recupererMeteo();
  runApp(MeteoApp(meteo: meteo));
}

Future<Map<String, dynamic>> recupererMeteo() async {
  final url = Uri.parse(
    'https://api.open-meteo.com/v1/forecast?latitude=50.78&longitude=3.13&current=temperature_2m,relative_humidity_2m,apparent_temperature,weather_code,wind_speed_10m,is_day&daily=sunrise,sunset&hourly=temperature_2m,weather_code,precipitation_probability,is_day&timezone=auto',
  );
  final reponse = await http.get(url);
  final donnees = jsonDecode(reponse.body);
  return donnees;
}

String descriptionMeteo(int code) {
  switch (code) {
    case 0:
      return 'Ciel dégagé';
    case 1:
      return 'Plutôt dégagé';
    case 2:
      return 'Partiellement nuageux';
    case 3:
      return 'Couvert';
    case 45:
    case 48:
      return 'Brouillard';
    case 51:
    case 53:
    case 55:
      return 'Bruine';
    case 56:
    case 57:
      return 'Bruine verglaçante';
    case 61:
    case 63:
    case 65:
      return 'Pluie';
    case 66:
    case 67:
      return 'Pluie verglaçante';
    case 71:
    case 73:
    case 75:
      return 'Neige';
    case 77:
      return 'Grains de neige';
    case 80:
    case 81:
    case 82:
      return 'Averses';
    case 85:
    case 86:
      return 'Averses de neige';
    case 95:
      return 'Orage';
    case 96:
    case 99:
      return 'Orage avec grêle';
    default:
      return 'Inconnu';
  }
}

IconData iconeMeteo(int code, int isDay) {
  switch (code) {
    case 0:
    case 1:
      if (isDay == 1) {
        return Icons.wb_sunny;
      } else {
        return Icons.nightlight;
      }
    case 2:
      return Icons.wb_cloudy;
    case 3:
      return Icons.cloud;
    case 45:
    case 48:
      return Icons.foggy;
    case 51:
    case 53:
    case 55:
    case 56:
    case 57:
    case 61:
    case 63:
    case 65:
    case 66:
    case 67:
      return Icons.grain;
    case 71:
    case 73:
    case 75:
    case 77:
      return Icons.ac_unit;
    case 80:
    case 81:
    case 82:
      return Icons.grain;
    case 85:
    case 86:
      return Icons.ac_unit;
    case 95:
      return Icons.thunderstorm;
    case 96:
    case 99:
      return Icons.thunderstorm;
    default:
      return Icons.help_outline;
  }
}

Color couleurMeteo(int code, int isDay) {
  switch (code) {
    case 0:
    case 1:
      if (isDay == 1) {
        return Colors.orange;
      } else {
        return Colors.grey;
      }
    case 2:
      return Colors.grey;
    case 3:
      return Colors.grey;
    case 45:
    case 48:
      return Colors.grey;
    case 51:
    case 53:
    case 55:
      return Colors.blue;
    case 56:
    case 57:
      return Colors.blue;
    case 61:
    case 63:
    case 65:
      return Colors.blue;
    case 66:
    case 67:
      return Colors.blue;
    case 71:
    case 73:
    case 75:
      return Colors.white;
    case 77:
      return Colors.white;
    case 80:
    case 81:
    case 82:
      return Colors.blue;
    case 85:
    case 86:
      return Colors.white;
    case 95:
      return Colors.yellow;
    case 96:
    case 99:
      return Colors.yellow;
    default:
      return Colors.black;
  }
}

String imageMeteo(int code, int isDay) {
  switch (code) {
    case 0:
    case 1:
      if (isDay == 1) {
        return 'assets/images/soleil.png';
      } else {
        return 'assets/images/lune.png';
      }
    case 2:
      if (isDay == 1) {
        return 'assets/images/nuage-soleil.png';
      } else {
        return 'assets/images/nuage-lune.png';
      }
    case 3:
      return 'assets/images/nuage-soleil.png';
    case 45:
    case 48:
      return 'assets/images/brouillard.png';
    case 51:
    case 53:
    case 55:
    case 56:
    case 57:
    case 61:
    case 63:
    case 65:
    case 66:
    case 67:
      return 'assets/images/pluie.png';
    case 71:
    case 73:
    case 75:
    case 77:
      return 'assets/images/neige.png';
    case 80:
    case 81:
    case 82:
      return 'assets/images/pluie.png';
    case 85:
    case 86:
      return 'assets/images/neige.png';
    case 95:
    case 96:
    case 99:
      return 'assets/images/orage.png';
    default:
      return 'assets/images/soleil.png';
  }
}

class MeteoApp extends StatelessWidget {
  final Map<String, dynamic> meteo;
  const MeteoApp({super.key, required this.meteo});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AccueilPage(meteo: meteo),
    );
  }
}

class AccueilPage extends StatelessWidget {
  final Map<String, dynamic> meteo;
  const AccueilPage({super.key, required this.meteo});

  @override
  Widget build(BuildContext context) {
    final debut = DateTime.now().hour;

    return Scaffold(
      backgroundColor: Colors.blue,
      body: Container(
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
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      SizedBox(height: 50),
                      Icon(Icons.location_on, size: 32, color: Colors.white),
                      SizedBox(width: 8),
                      Text(
                        'Halluin',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          shadows: [
                            Shadow(
                              color: Colors.black.withOpacity(0.5),
                              offset: Offset(2, 2),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.keyboard_arrow_down,
                        size: 24,
                        color: Colors.white,
                      ),
                      Spacer(),
                      Icon(Icons.settings, size: 32, color: Colors.white),
                    ],
                  ),
                  SizedBox(height: 40),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Image.asset(
                        imageMeteo(
                          meteo['current']['weather_code'],
                          meteo['current']['is_day'],
                        ),
                        width: 128,
                        height: 128,
                      ),
                      SizedBox(width: 10),
                      Column(
                        children: [
                          Text(
                            '${meteo['current']['temperature_2m'].round()}°C',
                            style: TextStyle(
                              fontSize: 64,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              shadows: [
                                Shadow(
                                  color: Colors.black.withOpacity(0.5),
                                  offset: Offset(2, 2),
                                  blurRadius: 4,
                                ),
                              ],
                            ),
                          ),
                          Text(
                            descriptionMeteo(meteo['current']['weather_code']),
                            style: TextStyle(
                              fontSize: 26,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              shadows: [
                                Shadow(
                                  color: Colors.black.withOpacity(0.5),
                                  offset: Offset(2, 2),
                                  blurRadius: 4,
                                ),
                              ],
                            ),
                          ),
                          Text(
                            'Ressenti : ${meteo['current']['apparent_temperature'].round()}°C',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white,
                              shadows: [
                                Shadow(
                                  color: Colors.black.withOpacity(0.5),
                                  offset: Offset(2, 2),
                                  blurRadius: 4,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  SizedBox(height: 60),

                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.5),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Column(
                          children: [
                            Icon(
                              Icons.water_drop,
                              size: 32,
                              color: Colors.blue,
                            ),
                            Text(
                              '${meteo['current']['relative_humidity_2m']}%',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black.withOpacity(0.5),
                                    offset: Offset(2, 2),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              'Humidité',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black.withOpacity(0.5),
                                    offset: Offset(2, 2),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        Column(
                          children: [
                            Icon(Icons.air, size: 32, color: Colors.white),
                            Text(
                              '${meteo['current']['wind_speed_10m']} km/h',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black.withOpacity(0.5),
                                    offset: Offset(2, 2),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              'Vent',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black.withOpacity(0.5),
                                    offset: Offset(2, 2),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        Column(
                          children: [
                            Icon(Icons.sunny, size: 32, color: Colors.orange),
                            Text(
                              '${meteo['daily']['sunrise'][0].split('T')[1]} / ${meteo['daily']['sunset'][0].split('T')[1]}',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black.withOpacity(0.5),
                                    offset: Offset(2, 2),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              'Lever/Coucher',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                                shadows: [
                                  Shadow(
                                    color: Colors.black.withOpacity(0.5),
                                    offset: Offset(2, 2),
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 20),

                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.8),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.5),
                          blurRadius: 10,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.access_time,
                              size: 32,
                              color: Colors.black,
                            ),
                            SizedBox(width: 15),
                            Text(
                              'Prévisions horaires',
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Spacer(),
                            Icon(
                              Icons.arrow_forward_ios,
                              size: 24,
                              color: Colors.black,
                            ),
                          ],
                        ),

                        SizedBox(height: 15),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            for (int i = debut; i < debut + 5; i++)
                              Column(
                                children: [
                                  Text(
                                    '${meteo['hourly']['time'][i].split('T')[1].substring(0, 2)}h',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.black,
                                    ),
                                  ),
                                  Icon(
                                    iconeMeteo(
                                      meteo['hourly']['weather_code'][i],
                                      meteo['hourly']['is_day'][i],
                                    ),
                                    color: couleurMeteo(
                                      meteo['hourly']['weather_code'][i],
                                      meteo['hourly']['is_day'][i],
                                    ),
                                    size: 32,
                                  ),
                                  Text(
                                    '${meteo['hourly']['temperature_2m'][i].round()}°C',
                                    style: TextStyle(
                                      fontSize: 18,
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 20),

                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.5),
                          blurRadius: 10,
                          offset: Offset(0, 4),
                        ),
                      ],
                      borderRadius: BorderRadius.circular(20),
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [
                          Colors.white.withValues(alpha: 1),
                          Colors.lightBlue.shade100.withValues(alpha: 1),
                        ],
                      ),
                    ),
                    child: Row(
                      children: [
                        Image.asset(
                          'assets/images/parapluie.png',
                          width: 48,
                          height: 48,
                        ),

                        SizedBox(width: 25),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Risque de pluie',
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            Text(
                              "${meteo['hourly']['precipitation_probability'][debut]}% dans l'heure",
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),

                        Spacer(),

                        Image.asset(
                          'assets/images/leau.png',
                          width: 48,
                          height: 48,
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 20),

                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.5),
                          blurRadius: 10,
                          offset: Offset(0, 4),
                        ),
                      ],
                      borderRadius: BorderRadius.circular(50),
                      color: const Color.fromARGB(164, 52, 110, 107),
                    ),

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Column(
                          children: [
                            Icon(
                              Icons.calendar_month_outlined,
                              size: 30,
                              color: Colors.white,
                            ),

                            SizedBox(height: 8),

                            Text(
                              'Prévisions',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),

                        Column(
                          children: [
                            Icon(Icons.home, size: 30, color: Colors.white),

                            SizedBox(height: 8),

                            Text(
                              'Accueil',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),

                        Column(
                          children: [
                            Icon(Icons.person, size: 30, color: Colors.white),

                            SizedBox(height: 8),

                            Text(
                              'Compte',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
