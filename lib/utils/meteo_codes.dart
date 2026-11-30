import 'package:flutter/material.dart';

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