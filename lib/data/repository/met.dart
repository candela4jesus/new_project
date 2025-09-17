import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiService {
  Future<dynamic> fetchData() async {
    final response = await http.get(Uri.parse(
        'https://api.themoviedb.org/3/movie/popular?api_key=55585eb234d7b8a7e817c7258fbad274'));
    if (response.statusCode == 200) {
      
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load data');
    }
  }
}
