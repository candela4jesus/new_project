
import 'package:movie_app/models/response_converter.dart';
import 'package:movie_app/utils/app_constants.dart';

import 'package:http/http.dart' as http;



class ApiClient {
  late String token;
  final String appBaseUrl;
  ApiClient({required this.appBaseUrl}) {
    token = AppConstants.TOKEN;
  }

  Future<dynamic> getData(String uri) async {
    final response =
        await http.get(Uri.parse("$appBaseUrl$uri?api_key=$token"));
    if (response.statusCode == 200) {
      // print(response.body);
      return ResponseConverter.convertHttpToGetxResponse(response);
    } else {
      throw Exception('Failed to load data');
    }
  }
}


