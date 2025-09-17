import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:movie_app/routes/route_helper.dart';
import 'package:movie_app/utils/colors.dart';
import 'package:movie_app/utils/dimensions.dart';
import 'package:movie_app/widgets/app_column.dart';
import 'package:movie_app/widgets/app_icon.dart';
import 'package:movie_app/widgets/big_text.dart';
import 'package:movie_app/widgets/expandable_text_widget.dart';

class PopularFoodDetail extends StatelessWidget {
  const PopularFoodDetail({super.key});

  @override
  Widget build(BuildContext context) {
    String me =
        "aedvajdgwdvgaedvajdgwdvghdghsadvgawdvahsdgvasdgvahsdggvbasdaedvajdgwdvghdghsadvgawdvahsdgvasdgvahsdggvbasdaedvajdgwdvghdghsadvgawdvahsdgvasdgvahsdggvbasdaedvajdgwdvghdghsadvgawdvahsdgvasdgvahsdggvbasdaedvajdgwdvghdghsadvgawdvahsdgvasdgvahsdggvbasdaedvajdgwdvghdghsadvgawdvahsdgvasdgvahsdggvbasdaedvajdgwdvghdghsadvgawdvahsdgvasdgvahsdggvbasdaedvajdgwdvghdghsadvgawdvahsdgvasdgvahsdggvbasdaedvajdgwdvghdghsadvgawdvahsdgvasdgvahsdggvbasdaedvajdgwdvghdghsadvgawdvahsdgvasdgvahsdggvbasdaedvajdgwdvghdghsadvgawdvahsdgvasdgvahsdggvbasdhdghsadvgawdvahsdgvasdgvahsdggvbasdaedvajdgwdvghdghsadvgawdvahsdgvasdgvahsdggvbasd";
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          //background image
          Positioned(
              left: 0,
              right: 0,
              child: Container(
                width: double.maxFinite,
                height: 350 * Dimensions.hpx,
                decoration: const BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage("assets/image/food1.png"),
                        fit: BoxFit.cover),
                    //borderRadius: BorderRadius.circular(30 * Dimensions.hpx),
                    color: Colors.amber),
              )),
          // icon widgets
          Positioned(
              top: 45 * Dimensions.hpx,
              left: 20 * Dimensions.hpx,
              right: 20 * Dimensions.hpx,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
               
                  GestureDetector(
                    onTap: () {
                      Get.toNamed(RouteHelper.getInitial());
                    },
                    child:   AppIcon(icon: Icons.arrow_back_ios),
                  ),
                  AppIcon(icon: Icons.shopping_cart_outlined)
                ],
              )),
          //introduction of food
          Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              top: 350 * Dimensions.hpx - 30 * Dimensions.hpx,
              child: Container(
                padding: EdgeInsets.only(
                  left: 20 * Dimensions.hpx,
                  right: 20 * Dimensions.hpx,
                  top: 20 * Dimensions.hpx,
                ),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(30 * Dimensions.hpx),
                        topRight: Radius.circular(30 * Dimensions.hpx)),
                    color: Colors.white),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const AppColumn(
                      text: 'Beef Salad',
                      rating: 3,
                      votecount: 8,
                      popularity: 8,
                    ),
                    SizedBox(
                      height: 20 * Dimensions.hpx,
                    ),
                    BigText(text: 'Introduce'),
                    Expanded(
                        child: SingleChildScrollView(
                      child: ExpandableTextWidget(
                        text: me,
                      ),
                    )),
                  ],
                ),
              )),
        ],
      ),
      bottomNavigationBar: Container(
        height: 120 * Dimensions.hpx,
        padding: EdgeInsets.only(
          top: 30 * Dimensions.hpx,
          bottom: 30 * Dimensions.hpx,
          left: 20 * Dimensions.hpx,
          right: 20 * Dimensions.hpx,
        ),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30 * Dimensions.hpx),
                topRight: Radius.circular(30 * Dimensions.hpx)),
            color: AppColors.buttonBackgroundColor),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
                padding: EdgeInsets.only(
                    left: 15 * Dimensions.hpx,
                    right: 15 * Dimensions.hpx,
                    top: 15 * Dimensions.hpx,
                    bottom: 15 * Dimensions.hpx),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20 * Dimensions.hpx),
                    color: Colors.white),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Icon(Icons.remove, color: AppColors.signColor),
                    SizedBox(
                      width: 5 * Dimensions.hpx,
                    ),
                    BigText(text: '0'),
                    SizedBox(
                      width: 5 * Dimensions.hpx,
                    ),
                    const Icon(Icons.add, color: AppColors.signColor),
                  ],
                )),
            Container(
              padding: EdgeInsets.only(
                  left: 15 * Dimensions.hpx,
                  right: 15 * Dimensions.hpx,
                  top: 15 * Dimensions.hpx,
                  bottom: 15 * Dimensions.hpx),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20 * Dimensions.hpx),
                  color: AppColors.mainColor),
              child: BigText(
                text: '\$ 10 | Add to Cart',
                color: Colors.white,
              ),
            )
          ],
        ),
      ),
    );
  }
}
