import 'package:flutter/material.dart';

class AppColors {
  static const Color textColor = Color(0xFFccc7c5);
  static const Color mainColor = Color.fromARGB(255, 74, 6, 134);
  static const Color mainColor2 = Color.fromARGB(255, 240, 48, 23);

  static const LinearGradient mainGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color.fromARGB(255, 74, 6, 134),
      //Color.fromARGB(255, 190, 125, 3),
      Color.fromARGB(255, 240, 48, 23)
    ], // Replace with your desired colors
  );

  static const Color iconColor1 = Color.fromARGB(255, 212, 95, 17);
  static const Color iconColor2 = Color(0xFFfcab88);
  static const Color paraColor = Color(0xFF8f837f);
  static const Color buttonBackgroundColor = Color(0xFFf7f6f4);
  static const Color signColor = Color(0xFFa9a29f);
  static const Color titleColor = Color(0xFF5c524f);
  static const Color mainBlackColor = Color(0xFF332d2b);
  static const Color yellowColor = Color(0xFFffd379);
}
