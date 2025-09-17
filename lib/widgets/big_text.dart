import 'package:flutter/material.dart';
import 'package:movie_app/utils/dimensions.dart';

// ignore: must_be_immutable
class BigText extends StatelessWidget {
  Color? color;
  final String text;
  double size;
  TextOverflow overFlow;
  BigText(
      {super.key,
      required this.text,
      this.color = const Color(0xFF332d2b),
      this.overFlow = TextOverflow.ellipsis,
      this.size = 0});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: 1,
      overflow: overFlow,
      style: TextStyle(
          fontFamily: 'Roboto',
          color: color,
          fontWeight: FontWeight.w500,
          fontSize: size == 0 ? Dimensions.hpx * 20 : size),
    );
  }
}
