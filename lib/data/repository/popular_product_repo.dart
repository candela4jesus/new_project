import 'package:get/get.dart';
import 'package:movie_app/data/api/api_client.dart';
import 'package:movie_app/utils/app_constants.dart';

class PopularProductRepo extends GetxService {
  final ApiClient apiClient;

  PopularProductRepo({required this.apiClient});

  Future<Response> getPopularProductList() async {
    Response response = await apiClient.getData(AppConstants.MOVIES_URI);
    return response;
  }
}
