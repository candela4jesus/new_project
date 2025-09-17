import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:movie_app/controllers/popular_product_controller.dart';
import 'package:movie_app/models/movies.dart';
import 'package:movie_app/routes/route_helper.dart';
import 'package:movie_app/utils/app_constants.dart';
import 'package:movie_app/utils/colors.dart';
import 'package:movie_app/utils/dimensions.dart';
import 'package:movie_app/widgets/app_column.dart';
import 'package:movie_app/widgets/big_text.dart';
import 'package:movie_app/widgets/small_text.dart';
import 'package:shimmer/shimmer.dart';

class FoodPageBody extends StatefulWidget {
  const FoodPageBody({super.key});

  @override
  State<FoodPageBody> createState() => _FoodPageBodyState();
}

class _FoodPageBodyState extends State<FoodPageBody> {
  PageController pageController = PageController(
    viewportFraction: 0.85 * Dimensions.hpx,
  );
  late int itemLenght;
  Timer? _timer;
  var _currPageValue = 0.0;
  final double _scaleFactor = 0.8 * Dimensions.hpx;
  final double _height = 220 * Dimensions.hpx;

  PageController pageController2 = PageController(
    viewportFraction: 0.85 * Dimensions.hpx,
  );

  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
      if (pageController.hasClients) {
        int nextPage = pageController.page!.toInt() + 1;
        if (nextPage >= itemLenght) {
          // Jump directly to the first page without scrolling
          pageController.jumpToPage(0);
        } else {
          // Otherwise, animate to the next page
          pageController.animateToPage(
            nextPage,
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut,
          );
        }
      }
    });
  }

  @override
  void initState() {
    super.initState();
    _startAutoScroll();
    pageController.addListener(() {
      setState(() {
        _currPageValue = pageController.page!;
      });
    });
    pageController2.addListener(() {
      setState(() {
        _currPageValue = pageController2.page!;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
    pageController2.dispose();
    pageController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        //Slider section
        GetBuilder<PopularProductController>(
          builder: (popularProduct) {
            itemLenght = popularProduct.popularProductList.movies!.length;
            return popularProduct.popularProductList.movies!.isEmpty
                ? SizedBox(
                    height: 300 * Dimensions.hpx,
                    child: PageView.builder(
                      controller: pageController2,
                      itemCount: 5,
                      itemBuilder: (context, position) {
                        return _unloadedWidget(position);
                      },
                    ),
                  )
                : SizedBox(
                    // color: Colors.red,
                    height: 300 * Dimensions.hpx,
                    child: PageView.builder(
                      controller: pageController,
                      itemCount:
                          popularProduct.popularProductList.movies!.length,
                      itemBuilder: (context, position) {
                        return GestureDetector(
                          onTap: () {
                            Get.toNamed(RouteHelper.getPopularFood(position));
                          },
                          child: _buildPageItem(
                            position,
                            popularProduct.popularProductList.movies![position],
                          ),
                        );
                      },
                    ),
                  );
          },
        ),
        Container(
          margin: EdgeInsets.only(left: 30 * Dimensions.hpx),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              BigText(text: 'Popular'),
              SizedBox(width: 10 * Dimensions.hpx),
              Container(
                margin: EdgeInsets.only(bottom: 4 * Dimensions.hpx),
                child: BigText(text: '.', color: Colors.black26),
              ),
              SizedBox(width: 10 * Dimensions.hpx),
              Container(
                margin: EdgeInsets.only(bottom: 2 * Dimensions.hpx),
                child: SmallText(text: 'Food Pairing'),
              ),
            ],
          ),
        ),
        SizedBox(height: 15 * Dimensions.hpx),
        //popular list
        GetBuilder<PopularProductController>(
          builder: (popular) {
            return Container(
              height: 150 * Dimensions.hpx,
              margin: EdgeInsets.only(
                left: 20 * Dimensions.hpx,
                right: 20 * Dimensions.hpx,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10 * Dimensions.hpx),
                color: Colors.white,
              ),
              child: popular.popularProductList.movies!.isEmpty
                  ? ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 5,
                      itemBuilder: (context, index) {
                        return Shimmer.fromColors(
                          direction: ShimmerDirection.ttb,
                          baseColor: AppColors.mainColor2.withOpacity(0.5),
                          highlightColor: AppColors.mainColor.withOpacity(0.5),
                          child: _emptyPopularListItem(),
                        );
                      },
                    )
                  : ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: popular.popularProductList.movies!.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            Get.toNamed(RouteHelper.getPopularFood(index));
                          },
                          child: _popularListItem(
                            popular.popularProductList.movies![index],
                          ),
                        );
                      },
                    ),
            );
          },
        ),
        SizedBox(height: 25 * Dimensions.hpx),
        Container(
          margin: EdgeInsets.only(left: 30 * Dimensions.hpx),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              BigText(text: 'Recommended'),
              SizedBox(width: 10 * Dimensions.hpx),
              Container(
                margin: EdgeInsets.only(bottom: 4 * Dimensions.hpx),
                child: BigText(text: '.', color: Colors.black26),
              ),
              SizedBox(width: 10 * Dimensions.hpx),
              Container(
                margin: EdgeInsets.only(bottom: 2 * Dimensions.hpx),
                child: SmallText(text: 'Food Pairing'),
              ),
            ],
          ),
        ),
        // grid items
        GetBuilder<PopularProductController>(
          builder: (popular) {
            return Container(
              margin: EdgeInsets.only(
                left: 20 * Dimensions.hpx,
                right: 20 * Dimensions.hpx,
              ),
              child: GridView.count(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                crossAxisCount: 2,
                crossAxisSpacing: 10 * Dimensions.hpx,
                mainAxisSpacing: 10 * Dimensions.hpx,
                children: popular.popularProductList.movies!.isEmpty
                    ? List.generate(
                        20,
                        (index) => Shimmer.fromColors(
                          direction: ShimmerDirection.ttb,
                          baseColor: AppColors.mainColor2.withOpacity(0.5),
                          highlightColor: AppColors.mainColor.withOpacity(0.5),
                          child: _emptyGridItem(),
                        ),
                      )
                    : List.generate(
                        popular.popularProductList.movies!.length,
                        (index) => GestureDetector(
                          onTap: () {
                            Get.toNamed(RouteHelper.getPopularFood(index));
                          },
                          child: _gridItem(
                            popular.popularProductList.movies![index],
                          ),
                        ),
                      ),
              ),
            );
          },
        ),
      ],
    );
  }

  Matrix4 transformer(int index) {
    Matrix4 matrix = Matrix4.identity();
    if (index == _currPageValue.floor()) {
      var currScale = 1 - (_currPageValue - index) * (1 - _scaleFactor);

      var currTrans = _height * (1 - currScale) / 2;
      matrix = Matrix4.diagonal3Values(1, currScale, 1)
        ..setTranslationRaw(0, currTrans, 0);
    } else if (index == _currPageValue.floor() + 1) {
      var currScale =
          _scaleFactor + (_currPageValue - index + 1) * (1 - _scaleFactor);
      var currTrans = _height * (1 - currScale) / 2;
      //matrix = Matrix4.diagonal3Values(1, currScale, 1);
      matrix = Matrix4.diagonal3Values(1, currScale, 1)
        ..setTranslationRaw(0, currTrans, 0);
    } else if (index == _currPageValue.floor() - 1) {
      var currScale = 1 - (_currPageValue - index) * (1 - _scaleFactor);
      var currTrans = _height * (1 - currScale) / 2;
      //matrix = Matrix4.diagonal3Values(1, currScale, 1);
      matrix = Matrix4.diagonal3Values(1, currScale, 1)
        ..setTranslationRaw(0, currTrans, 0);
    } else {
      var currScale = 0.8;
      var currTrans = _height * (1 - currScale) / 2;
      matrix = Matrix4.diagonal3Values(1, currScale, 1)
        ..setTranslationRaw(0, currTrans, 0);
    }
    return matrix;
  }

  // PAGE VIEW WIDGET
  Widget _buildPageItem(int index, Movie movie) {
    Matrix4 matrix = transformer(index);

    return Transform(
      transform: matrix,
      child: Stack(
        children: [
          Container(
            height: 220 * Dimensions.hpx,
            margin: EdgeInsets.only(
              left: 10 * Dimensions.hpx,
              right: 10 * Dimensions.hpx,
            ),
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(
                  AppConstants.IMAGE_BASE_URL + movie.backdropPath!,
                ),
                fit: BoxFit.cover,
              ),
              borderRadius: BorderRadius.circular(30 * Dimensions.hpx),
              color: index.isEven ? Colors.blue : Colors.amber,
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 120 * Dimensions.hpx,
              margin: EdgeInsets.only(
                left: 30 * Dimensions.hpx,
                right: 30 * Dimensions.hpx,
                bottom: 20 * Dimensions.hpx,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20 * Dimensions.hpx),
                color: Colors.white,
                boxShadow: const [
                  BoxShadow(
                    color: Color(0xFFe8e8e8),
                    blurRadius: 5.0,
                    offset: Offset(0, 5),
                  ),
                  BoxShadow(color: Colors.white, offset: Offset(5, 0)),
                  BoxShadow(color: Colors.white, offset: Offset(-5, 0)),
                ],
              ),
              child: Container(
                padding: EdgeInsets.only(
                  top: 10 * Dimensions.hpx,
                  left: 15 * Dimensions.hpx,
                  right: 15 * Dimensions.hpx,
                ),
                child: AppColumn(
                  text: movie.originalTitle!,
                  rating: movie.voteAverage!.floor(),
                  votecount: movie.voteCount!,
                  popularity: movie.popularity!,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _unloadedWidget(index) {
    Matrix4 matrix = transformer(index);

    return Transform(
      transform: matrix,
      child: Shimmer.fromColors(
        baseColor: AppColors.mainColor2.withOpacity(0.5),
        highlightColor: AppColors.mainColor.withOpacity(0.5),
        child: Stack(
          children: [
            Container(
              height: 220 * Dimensions.hpx,
              margin: EdgeInsets.only(
                left: 10 * Dimensions.hpx,
                right: 10 * Dimensions.hpx,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30 * Dimensions.hpx),
                color: Colors.blue,
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: 120 * Dimensions.hpx,
                margin: EdgeInsets.only(
                  left: 30 * Dimensions.hpx,
                  right: 30 * Dimensions.hpx,
                  bottom: 30 * Dimensions.hpx,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20 * Dimensions.hpx),
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _popularListItem(Movie movie) {
    return Container(
      margin: EdgeInsets.only(right: 10 * Dimensions.hpx),
      height: 120 * Dimensions.hpx,
      width: 120 * Dimensions.hpx,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(AppConstants.IMAGE_BASE_URL + movie.posterPath!),
          fit: BoxFit.fill,
        ),
        borderRadius: BorderRadius.circular(20 * Dimensions.hpx),
        color: Colors.blue,
      ),
    );
  }

  Widget _emptyPopularListItem() {
    return Container(
      margin: EdgeInsets.only(right: 10 * Dimensions.hpx),
      height: 120 * Dimensions.hpx,
      width: 120 * Dimensions.hpx,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20 * Dimensions.hpx),
        color: Colors.blue,
      ),
    );
  }

  Widget _gridItem(Movie movie) {
    return Container(
      margin: EdgeInsets.only(
        left: 15 * Dimensions.hpx,
        right: 15 * Dimensions.hpx,
      ),
      height: 200 * Dimensions.hpx,
      width: 80 * Dimensions.hpx,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(AppConstants.IMAGE_BASE_URL + movie.posterPath!),
          fit: BoxFit.fill,
        ),
        borderRadius: BorderRadius.circular(20 * Dimensions.hpx),
        color: Colors.blue,
      ),
    );
  }

  Widget _emptyGridItem() {
    return Container(
      margin: EdgeInsets.only(
        left: 15 * Dimensions.hpx,
        right: 15 * Dimensions.hpx,
      ),
      height: 200 * Dimensions.hpx,
      width: 80 * Dimensions.hpx,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20 * Dimensions.hpx),
        color: Colors.blue,
      ),
    );
  }
}
