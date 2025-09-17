import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:movie_app/controllers/popular_product_controller.dart';
import 'package:movie_app/models/movies.dart';
import 'package:movie_app/routes/route_helper.dart';
import 'package:movie_app/utils/app_constants.dart';
import 'package:movie_app/utils/colors.dart';
import 'package:movie_app/utils/dimensions.dart';
import 'package:movie_app/widgets/app_icon.dart';
import 'package:movie_app/widgets/big_text.dart';
import 'package:movie_app/widgets/expandable_text_widget.dart';
import 'package:shimmer/shimmer.dart';

// ignore: must_be_immutable
class RecomendedFoodDetail extends StatelessWidget {
  int pageId;
  RecomendedFoodDetail({required this.pageId, super.key});

  @override
  Widget build(BuildContext context) {
    Movie movie =
        Get.find<PopularProductController>().popularProductList.movies![pageId];
    print("page id is $pageId");
    print("movie name is ${movie.originalTitle}");
    String me =
        "aedvajdgwdvgaedvajdgwdvghdghsadvgawdvahsdgvasdgvahsdggvbasdaedvajdgwdvghdghsadvgawdvahsdgvasdgvahsdggvbasdaedvajdgwdvghdghsadvgawdvahsdgvasdgvahsdggvbasdaedvajdgwdvghdghsadvgawdvahsdgvasdgvahsdggvbasdaedvajdgwdvghdghsadvgawdvahsdgvasdgvahsdggvbasdaedvajdgwdvghdghsadvgawdvahsdgvasdgvahsdggvbasdaedvajdgwdvghdghsadvgawdvahsdgvasdgvahsdggvbasdaedvajdgwdvghdghsadvgawdvahsdgvasdgvahsdggvbasdaedvajdgwdvghdghsadvgawdvahsdgvasdgvahsdggvbasdaedvajdgwdvghdghsadvgawdvahsdgvasdgvahsdggvbasdaedvajdgwdvghdghsadvgawdvahsdgvasdgvahsdggvbasdhdghsadvgawdvahsdgvasdgvahsdggvbasdaedvajdgwdvghdghsadvgawdvahsdgvasdgvahsdggvbasd";

    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(slivers: [
        SliverAppBar(
          automaticallyImplyLeading: false,
          toolbarHeight: 70 * Dimensions.hpx,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () {
                  Get.toNamed(RouteHelper.getInitial());
                },
                child: AppIcon(icon: Icons.clear),
              ),
              AppIcon(icon: Icons.favorite)
            ],
          ),
          bottom: PreferredSize(
              preferredSize: Size.fromHeight(30 * Dimensions.hpx),
              child: Container(
                width: double.maxFinite,
                padding: EdgeInsets.only(
                  top: 5 * Dimensions.hpx,
                ),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20 * Dimensions.hpx),
                        topRight: Radius.circular(20 * Dimensions.hpx)),
                    color: Colors.white),
                child: Center(
                  child: BigText(
                    text: movie.originalTitle!,
                    size: 26 * Dimensions.hpx,
                  ),
                ),
              )),
          pinned: true,
          backgroundColor: const Color.fromARGB(255, 78, 47, 1),
          expandedHeight: 300 * Dimensions.hpx,
          flexibleSpace: FlexibleSpaceBar(
              background: Image.network(
            AppConstants.IMAGE_BASE_URL + movie.backdropPath!,
            width: double.maxFinite,
            fit: BoxFit.cover,
          )),
        ),
        SliverToBoxAdapter(
          child: Container(
            margin: EdgeInsets.only(
              left: 30 * Dimensions.hpx,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: EdgeInsets.only(
                    right: 20 * Dimensions.hpx,
                    top: 10 * Dimensions.hpx,
                  ),
                  child: ExpandableTextWidget(
                    text: movie.overview!,
                  ),
                ),
                SizedBox(
                  height: 40 * Dimensions.hpx,
                ),
                Container(
                  margin: EdgeInsets.only(bottom: 2 * Dimensions.hpx),
                  child: BigText(text: 'Actors'),
                ),  SizedBox(
                  height: 20 * Dimensions.hpx,
                ),
                GetBuilder<PopularProductController>(builder: (popular) {
                  return Container(
                    height: 150 * Dimensions.hpx,
                    margin: EdgeInsets.only(
                        right: 20 * Dimensions.hpx),
                    decoration: BoxDecoration(
                        borderRadius:
                            BorderRadius.circular(10 * Dimensions.hpx),
                        color: Colors.white),
                    child: popular.popularProductList.movies!.isEmpty
                        ? ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: 5,
                            itemBuilder: (context, index) {
                              return Shimmer.fromColors(
                                direction: ShimmerDirection.ttb,
                                baseColor:
                                    AppColors.mainColor2.withOpacity(0.5),
                                highlightColor:
                                    AppColors.mainColor.withOpacity(0.5),
                                child: _emptyPopularListItem(),
                              );
                            })
                        : ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount:
                                popular.popularProductList.movies!.length,
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                onTap: () {
                                  Get.toNamed(
                                      RouteHelper.getPopularFood(index));
                                },
                                child: _popularListItem(
                                    popular.popularProductList.movies![index]),
                              );
                            }),
                  );
                }),
              ],
            ),
          ),
        )
      ]),
      // bottomNavigationBar: Column(
      //   mainAxisSize: MainAxisSize.min,
      //   children: [
      //     Container(
      //       padding: EdgeInsets.only(
      //         left: 50 * Dimensions.hpx,
      //         right: 50 * Dimensions.hpx,
      //         top: 10 * Dimensions.hpx,
      //         bottom: 10 * Dimensions.hpx,
      //       ),
      //       child: Row(
      //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //         children: [
      //           AppIcon(
      //               icon: Icons.remove,
      //               iconSize: 16 * Dimensions.hpx,
      //               iconColor: Colors.white,
      //               backgroundColor: AppColors.mainColor),
      //           BigText(
      //             text: '\$ 10.99 X 0',
      //             color: AppColors.mainBlackColor,
      //           ),
      //           AppIcon(
      //               icon: Icons.add,
      //               iconSize: 24 * Dimensions.hpx,
      //               iconColor: Colors.white,
      //               backgroundColor: AppColors.mainColor),
      //         ],
      //       ),
      //     ),
      //     Container(
      //       height: 120 * Dimensions.hpx,
      //       padding: EdgeInsets.only(
      //         top: 30 * Dimensions.hpx,
      //         bottom: 30 * Dimensions.hpx,
      //         left: 30 * Dimensions.hpx,
      //         right: 30 * Dimensions.hpx,
      //       ),
      //       decoration: BoxDecoration(
      //           borderRadius: BorderRadius.only(
      //               topLeft: Radius.circular(30 * Dimensions.hpx),
      //               topRight: Radius.circular(30 * Dimensions.hpx)),
      //           color: AppColors.buttonBackgroundColor),
      //       child: Row(
      //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //         children: [
      //           // Container(
      //           //     padding: EdgeInsets.only(
      //           //         left: 15 * Dimensions.hpx,
      //           //         right: 15 * Dimensions.hpx,
      //           //         top: 15 * Dimensions.hpx,
      //           //         bottom: 15 * Dimensions.hpx),
      //           //     decoration: BoxDecoration(
      //           //         borderRadius:
      //           //             BorderRadius.circular(15 * Dimensions.hpx),
      //           //         color: Colors.white),
      //           //     child: const Icon(
      //           //       Icons.favorite,
      //           //       color: AppColors.mainColor,
      //           //     )),
      //           // Container(
      //           //   padding: EdgeInsets.only(
      //           //       left: 15 * Dimensions.hpx,
      //           //       right: 15 * Dimensions.hpx,
      //           //       top: 15 * Dimensions.hpx,
      //           //       bottom: 15 * Dimensions.hpx),
      //           //   decoration: BoxDecoration(
      //           //       borderRadius: BorderRadius.circular(20 * Dimensions.hpx),
      //           //       color: AppColors.mainColor),
      //           //   child: BigText(
      //           //     text: '\$ 10 | Add to Cart',
      //           //     color: Colors.white,
      //           //   ),
      //           // )
      //         ],
      //       ),
      //     ),
      //   ],
      // ),
    );
  }

  Widget _emptyPopularListItem() {
    return Container(
      margin: EdgeInsets.only(right: 10 * Dimensions.hpx),
      height: 120 * Dimensions.hpx,
      width: 120 * Dimensions.hpx,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20 * Dimensions.hpx),
          color: Colors.blue),
    );
  }

  Widget _popularListItem(Movie movie) {
    return Container(
      margin: EdgeInsets.only(right: 10 * Dimensions.hpx),
      height: 120 * Dimensions.hpx,
      width: 120 * Dimensions.hpx,
      decoration: BoxDecoration(
          image: DecorationImage(
              image:
                  NetworkImage(AppConstants.IMAGE_BASE_URL + movie.posterPath!),
              fit: BoxFit.fill),
          borderRadius: BorderRadius.circular(20 * Dimensions.hpx),
          color: Colors.blue),
    );
  }
}
