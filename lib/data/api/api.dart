import 'package:get/get.dart';
import 'package:movie_app/utils/app_constants.dart';

// import 'package:http/http.dart' as http;
// import 'dart:convert';

class ApiClient extends GetConnect implements GetxService {
  late String token;
  final String appBaseUrl;

  late Map<String, String> _mainHeaders;

  ApiClient({required this.appBaseUrl}) {
    baseUrl = appBaseUrl;
    timeout = Duration(seconds: 30);
    token = AppConstants.TOKEN;
    _mainHeaders = {
      'Content-type': 'application/json; charset=UTF-8',
      'Authorization': 'Bearer $token', // Corrected typo here
    };
  }

 Future<Response> getData(String uri) async {
  print('THIS IS API');
  try {
    Response response = await get(uri, headers: _mainHeaders);
    if (response.status.hasError) {
      return Future.error(response.statusText!);
    } else {
      print('Tresponse'); // Moved print statement here
      return response;
    }
  } on Exception catch (e) {
    return Future.error(e.toString());
  }
}

}

// class ApiService {
//   late String token;
//   final String appBaseUrl;
//   ApiService({required this.appBaseUrl}) {
    
//     token = AppConstants.TOKEN;
//     _mainHeaders = {
//       'Content-type': 'application/json; charset=UTF-8',
//       'Authorization': 'Bearer $token', // Corrected typo here
//     };
//   }

//   Future<dynamic> getData() async {
//     final response = await http.get(Uri.parse(
//         'https://api.themoviedb.org/3/movie/popular?api_key=55585eb234d7b8a7e817c7258fbad274'));
//     if (response.statusCode == 200) {
//       return json.decode(response.body);
//     } else {
//       throw Exception('Failed to load data');
//     }
//   }
// }
