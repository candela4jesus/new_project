import 'package:flutter/material.dart';
import 'package:movie_app/utils/dimensions.dart';

// ignore: must_be_immutable
class SmallText extends StatelessWidget {
  Color? color;
  final String text;
  double size;
  double height;
  SmallText(
      {super.key,
      required this.text,
      this.color = const Color.fromARGB(150, 78, 76, 76),
      this.size = 0,
      this.height = 0});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
          fontFamily: 'Roboto',
          color: color,
          fontSize: size == 0 ? 14 * Dimensions.hpx : size,
          height: height == 0 ? 1.2 * Dimensions.hpx : height),
    );
  }
}
