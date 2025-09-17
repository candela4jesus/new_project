
import 'package:get/get.dart';
import 'package:movie_app/controllers/popular_product_controller.dart';
import 'package:movie_app/data/api/api_client.dart';
import 'package:movie_app/data/repository/popular_product_repo.dart';

Future<void> init() async {
  print('repos initialized');
  //initialize api client
  Get.lazyPut(() => ApiClient(appBaseUrl: "https://api.themoviedb.org"));

  //initialize repositories
  Get.lazyPut(() => PopularProductRepo(apiClient: Get.find()));

  //initialize controllers
  Get.lazyPut(() => PopularProductController(popularProductRepo: Get.find()));
}
