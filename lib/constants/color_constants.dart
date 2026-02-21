import 'package:flutter/material.dart';

class ColorConstants {
  static const accent = Colors.orange;
  static const primary = Colors.lightBlue;
  static const darkText = Colors.black;
  static const lightText = Colors.white;
  static const darkBackground = Colors.black;
  static const errorBackground = Colors.red;
  static const progressBackground = Color.fromRGBO(255, 255, 255, 0.3);
  static const lightBackground = Color.fromARGB(255, 235, 227, 227);
  static const backgroundGradientStart = Color.fromARGB(255, 44, 120, 155);
  static const backgroundGradientEnd = Colors.lightBlue;
  static const containerGradientStart = Color.fromARGB(255, 179, 131, 57);
  static const containerGrradientEnd = Colors.orange;
}

LinearGradient historyScreenBackground = LinearGradient(
  colors: [
    ColorConstants.backgroundGradientStart,
    ColorConstants.backgroundGradientEnd,
  ],
  begin: Alignment.topRight,
  end: Alignment.bottomLeft,
  stops: [0.0, 1.0],
);

LinearGradient containerBackground = LinearGradient(
  colors: [
    ColorConstants.containerGradientStart,
    ColorConstants.containerGrradientEnd,
  ],
  begin: Alignment.topRight,
  end: Alignment.bottomLeft,
  stops: [0.0, 1.0],
);
