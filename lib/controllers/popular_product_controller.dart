import 'dart:async';

import 'package:get/get.dart';
import 'package:movie_app/data/repository/popular_product_repo.dart';
import 'package:movie_app/models/movies.dart';

class PopularProductController extends GetxController {
  final PopularProductRepo popularProductRepo;
  var isLoading = false.obs;
  var isError = false.obs;
  Timer? _retryTimer;

  PopularProductController({required this.popularProductRepo});

  MovieList _popularProductList = MovieList(movies: []);
  MovieList get popularProductList => _popularProductList;

  @override
  void onInit() {
    super.onInit();
    getPopularProductList();
  }

  Future<void> getPopularProductList() async {
    try {
      // Replace with your API request logic
      Response response = await popularProductRepo.getPopularProductList();

      if (response.statusCode != 200) {
        // Handle error, and set up a retry
        isError(true);
        _popularProductList = MovieList(movies: []);
        update();
        print('getPopularProductList failed');
        _scheduleRetry();
      } else {
        print('getPopularProductList SUCCESS');
        // _popularProductList = MovieList(movies: []);
        _popularProductList = MovieList.fromJson(response.body);
        //print(_popularProductList.totalMovie.toString());
        update();
      }
    } catch (e) {
      isError(true);
      _scheduleRetry();
    } finally {
      isLoading(false);
    }
  }

  void _scheduleRetry() {
    _retryTimer?.cancel(); // Cancel any existing timer
    _retryTimer = Timer(const Duration(seconds: 5), () {
      getPopularProductList();
    });
  }

  @override
  void onClose() {
    _retryTimer?.cancel(); // Cancel the timer when the controller is disposed
    super.onClose();
  }

 
}

