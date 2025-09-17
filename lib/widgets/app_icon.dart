import 'package:flutter/material.dart';
import 'package:movie_app/utils/dimensions.dart';

class AppIcon extends StatelessWidget {
  final IconData icon;
  final Color backgroundColor;
  final Color iconColor;
  final double size;
  final double iconSize;

  AppIcon(
      {super.key,
      required this.icon,
      this.backgroundColor = const Color(0xFFfcf4e4),
      this.iconColor = const Color(0xFF756d54),
      this.size = 0,
      this.iconSize = 0});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size == 0 ? 40 * Dimensions.hpx : size,
      height: size == 0 ? 40 * Dimensions.hpx : size,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(
              size == 0 ? 40 * Dimensions.hpx / 2 : size / 2),
          color: backgroundColor),
      child: Icon(icon,
          color: iconColor,
          size: iconSize == 0 ? 16 * Dimensions.hpx : iconSize),
    );
  }
}
