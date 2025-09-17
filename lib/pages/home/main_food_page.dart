// import 'package:flutter/material.dart';
// import 'package:movie_app/pages/home/food_page_body.dart';
// import 'package:movie_app/utils/colors.dart';
// import 'package:movie_app/utils/dimensions.dart';
// import 'package:movie_app/widgets/big_text.dart';
// import 'package:movie_app/widgets/small_text.dart';

// class MainFoodPage extends StatefulWidget {
//   const MainFoodPage({super.key});

//   @override
//   State<MainFoodPage> createState() => _MainFoodPageState();
// }

// class _MainFoodPageState extends State<MainFoodPage> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           //showing the header
//           Container(
//             margin: EdgeInsets.only(
//               top: 45 * Dimensions.hpx,
//               left: 20 * Dimensions.hpx,
//               right: 20 * Dimensions.hpx,
//               bottom: 15 * Dimensions.hpx,
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Column(
//                   children: [
//                     BigText(
//                       text: "Nigeria",
//                       color: AppColors.mainColor,
//                       size: 20 * Dimensions.hpx,
//                     ),
//                     Row(
//                       children: [
//                         SmallText(text: 'Lagos', color: Colors.black54),
//                         Icon(Icons.arrow_drop_down, size: 20 * Dimensions.hpx),
//                       ],
//                     ),
//                   ],
//                 ),
//                 Center(
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       BigText(
//                         text: "Scene Stream",
//                         color: AppColors.mainColor,
//                         size: 28 * Dimensions.hpx,
//                       ),
//                       Container(
//                         width: 45 * Dimensions.hpx,
//                         height: 45 * Dimensions.hpx,
//                         decoration: BoxDecoration(
//                           image: const DecorationImage(
//                             image: AssetImage('assets/image/icon/icon.png'),
//                           ),
//                           borderRadius: BorderRadius.circular(
//                             15 * Dimensions.hpx,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Center(
//                   child: Container(
//                     width: 40 * Dimensions.hpx,
//                     height: 40 * Dimensions.hpx,
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(15 * Dimensions.hpx),
//                       gradient: AppColors.mainGradient,
//                     ),
//                     child: Icon(
//                       Icons.search,
//                       color: Colors.white,
//                       size: 22 * Dimensions.hpx,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           //showing the body
//           Expanded(child: SingleChildScrollView(child: FoodPageBody())),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:movie_app/pages/home/food_page_body.dart';
import 'package:movie_app/utils/colors.dart';
import 'package:movie_app/utils/dimensions.dart';
import 'package:movie_app/widgets/big_text.dart';
import 'package:movie_app/widgets/small_text.dart';

class MainFoodPage extends StatefulWidget {
  const MainFoodPage({super.key});

  @override
  State<MainFoodPage> createState() => _MainFoodPageState();
}

class _MainFoodPageState extends State<MainFoodPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Header Section
          Container(
            margin: EdgeInsets.only(
              top: 45 * Dimensions.hpx,
              left: 20 * Dimensions.hpx,
              right: 20 * Dimensions.hpx,
              bottom: 15 * Dimensions.hpx,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    BigText(
                      text: "Nigeria",
                      color: AppColors.mainColor,
                      size: 20 * Dimensions.hpx,
                    ),
                    Row(
                      children: [
                        SmallText(text: 'Lagos', color: Colors.black54),
                        Icon(Icons.arrow_drop_down, size: 20 * Dimensions.hpx),
                      ],
                    ),
                  ],
                ),
                Center(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      BigText(
                        text: "Scene Stream",
                        color: AppColors.mainColor,
                        size: 28 * Dimensions.hpx,
                      ),
                      SizedBox(width: 10),
                      Container(
                        width: 45 * Dimensions.hpx,
                        height: 45 * Dimensions.hpx,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('assets/image/icon/icon.png'),
                          ),
                          borderRadius: BorderRadius.circular(
                            15 * Dimensions.hpx,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Center(
                  child: Container(
                    width: 40 * Dimensions.hpx,
                    height: 40 * Dimensions.hpx,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15 * Dimensions.hpx),
                      gradient: AppColors.mainGradient,
                    ),
                    child: Icon(
                      Icons.search,
                      color: Colors.white,
                      size: 22 * Dimensions.hpx,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Body Section - SingleChildScrollView with placeholder content
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  FoodPageBody(),
                  // // Placeholder for body content (e.g., movies or food list)
                  // Container(
                  //   margin: EdgeInsets.only(top: 20),
                  //   child: Column(
                  //     children: [
                  //       _buildSectionHeader('Popular Dishes', 'Food Pairing'),
                  //       _buildSectionContent(),
                  //       SizedBox(height: 25),
                  //       _buildSectionHeader(
                  //         'Recommended Dishes',
                  //         'Food Pairing',
                  //       ),
                  //       _buildSectionContent(),
                  //     ],
                  //   ),
                  // ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper function to build section headers
  Widget _buildSectionHeader(String title, String subtitle) {
    return Container(
      margin: EdgeInsets.only(left: 30 * Dimensions.hpx),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          BigText(text: title),
          SizedBox(width: 10 * Dimensions.hpx),
          Container(
            margin: EdgeInsets.only(bottom: 4 * Dimensions.hpx),
            child: BigText(text: '.', color: Colors.black26),
          ),
          SizedBox(width: 10 * Dimensions.hpx),
          Container(
            margin: EdgeInsets.only(bottom: 2 * Dimensions.hpx),
            child: SmallText(text: subtitle),
          ),
        ],
      ),
    );
  }

  // Helper function to build section content (this can be a list or grid)
  Widget _buildSectionContent() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10 * Dimensions.hpx),
      height: 200 * Dimensions.hpx,
      color: Colors.grey[200], // Temporary background for sections
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.fastfood,
              size: 50 * Dimensions.hpx,
              color: AppColors.mainColor,
            ),
            SizedBox(height: 10),
            Text(
              'Delicious Dish Placeholder',
              style: TextStyle(
                fontSize: 16 * Dimensions.hpx,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 5),
            Text(
              'Pair it with your favorite drink!',
              style: TextStyle(
                fontSize: 12 * Dimensions.hpx,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
