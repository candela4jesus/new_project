import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:movie_app/controllers/popular_product_controller.dart';
import 'package:movie_app/routes/route_helper.dart';
import 'helper/dependencies.dart' as dep;
import 'package:movie_app/pages/home/main_food_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dep.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    Get.find<PopularProductController>().getPopularProductList();
    // print('getPopularProductList SUCCESS');
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',

      home: const MainFoodPage(),
      initialRoute: RouteHelper.initial,
      getPages: RouteHelper.routes,
    );
  }
}
