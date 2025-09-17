import 'package:flutter/material.dart';
import 'package:movie_app/utils/colors.dart';
import 'package:movie_app/utils/dimensions.dart';
import 'package:movie_app/widgets/big_text.dart';
import 'package:movie_app/widgets/icon_and_text_widget.dart';
import 'package:movie_app/widgets/small_text.dart';

class AppColumn extends StatelessWidget {
  final String text;
  final int rating;
  final int votecount;
  final double popularity;
  const AppColumn(
      {super.key,
      required this.text,
      required this.rating,
      required this.votecount,
      required this.popularity});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BigText(text: text, size: Dimensions.hpx * 22),
        SizedBox(height: 10 * Dimensions.hpx),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Wrap(
              children: List.generate(
                  (rating / 2).floor(),
                  (index) => Icon(
                        Icons.star,
                        color: AppColors.mainColor,
                        size: 16 * Dimensions.hpx,
                      )),
            ),
            // SizedBox(width: 10 * Dimensions.hpx),
            SmallText(text: (rating / 2).floor().toString()),
            // SizedBox(width: 10 * Dimensions.hpx),
            SmallText(text: '$votecount Comments')
          ],
        ),
        SizedBox(height: 10 * Dimensions.hpx),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const IconAndTextWidget(
              icon: Icons.circle_sharp,
              iconColor: AppColors.iconColor1,
              text: 'Normal',
            ),
            IconAndTextWidget(
              icon: Icons.location_on,
              iconColor: AppColors.mainColor,
              text: '$popularity',
            ),
            const IconAndTextWidget(
              icon: Icons.access_time_rounded,
              iconColor: AppColors.iconColor2,
              text: '35min',
            ),
          ],
        )
      ],
    );
  }
}
