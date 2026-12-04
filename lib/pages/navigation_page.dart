import 'package:flutter/material.dart';
import 'package:flutter_meteo/pages/accueil_page.dart';
import 'package:flutter_meteo/pages/previsions_page.dart';
import 'package:flutter_meteo/pages/account_page.dart';

class NavigationPage extends StatefulWidget {
  final Map<String, dynamic> meteo;
  const NavigationPage({super.key, required this.meteo});

  @override
  State<NavigationPage> createState() => _NavigationPageState();
}

class _NavigationPageState extends State<NavigationPage> {
  int indexSelectionne = 1; // 0 = Prévisions, 1 = Accueil, 2 = Compte

  @override
  Widget build(BuildContext context) {
    final pages = [
      PrevisionsPage(meteo: widget.meteo),
      AccueilPage(meteo: widget.meteo),
      AccountPage(meteo: widget.meteo),
    ];
    return Scaffold(
      extendBody: true,
      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(16),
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
            GestureDetector(
              onTap: () {
                setState(() {
                  indexSelectionne = 0;
                });
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.calendar_month_outlined,
                    size: 30,
                    color: indexSelectionne == 0 ? Colors.blue : Colors.white,
                  ),

                  SizedBox(height: 8),

                  Text(
                    'Prévisions',
                    style: TextStyle(
                      fontSize: 14,
                      color: indexSelectionne == 0 ? Colors.blue : Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            GestureDetector(
              onTap: () {
                setState(() {
                  indexSelectionne = 1;
                });
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.home, size: 30, color: indexSelectionne == 1 ? Colors.blue : Colors.white),

                  SizedBox(height: 8),

                  Text(
                    'Accueil',
                    style: TextStyle(
                      fontSize: 14, 
                      color: indexSelectionne == 1 ? Colors.blue : Colors.white),
                  ),
                ],
              ),
            ),

            GestureDetector(
              onTap: () {
                setState(() {
                  indexSelectionne = 2;
                });
              },

              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.person, size: 30, color: indexSelectionne == 2 ? Colors.blue : Colors.white),

                  SizedBox(height: 8),

                  Text(
                    'Compte',
                    style: TextStyle(
                      fontSize: 14,
                      color: indexSelectionne == 2 ? Colors.blue : Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      body: pages[indexSelectionne],
    );
  }
}
