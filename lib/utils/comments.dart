// class ApiClient extends GetConnect implements GetxService {
//   late String token;
//   final String appBaseUrl;

//   late Map<String, String> _mainHeaders;

//   ApiClient({required this.appBaseUrl}) {
//     baseUrl = appBaseUrl;
//     timeout = Duration(seconds: 30);
//     token = AppConstants.TOKEN;
//     _mainHeaders = {
//       'Content-type': 'application/json; charset=UTF-8',
//       'Authorization': 'Bearer $token', // Corrected typo here
//     };
//   }

//   Future<Response> getData(String uri) async {

//     try {
//       Response response = await get(uri, headers: _mainHeaders);

//       if (response.status.hasError) {
//         print('THIS IS error');
//         return Future.error(response.statusText!);
//       } else {
//         return response;
//         print('Tresponse');
//       }
//     } on Exception catch (e) {
//       return Future.error(e.toString());
//     }
//   }
// }


  // Map<String, dynamic> toJson() {
  //   final Map<String, dynamic> data = new Map<String, dynamic>();
  //   data['adult'] = this.adult;
  //   data['backdrop_path'] = this.backdropPath;
  //   data['genre_ids'] = this.genreIds;
  //   data['id'] = this.id;
  //   data['original_language'] = this.originalLanguage;
  //   data['original_title'] = this.originalTitle;
  //   data['overview'] = this.overview;
  //   data['popularity'] = this.popularity;
  //   data['poster_path'] = this.posterPath;
  //   data['release_date'] = this.releaseDate;
  //   data['title'] = this.title;
  //   data['video'] = this.video;
  //   data['vote_average'] = this.voteAverage;
  //   data['vote_count'] = this.voteCount;
  //   return data;
  // }

    // Map<String, dynamic> toJson() {
  //   final Map<String, dynamic> data = new Map<String, dynamic>();
  //   data['page'] = this.page;
  //   if (this.Movie != null) {
  //     data['Movie'] = this.Movie!.map((v) => v.toJson()).toList();
  //   }
  //   data['total_pages'] = this.totalPages;
  //   data['total_Movie'] = this.totalMovie;
  //   return data;
  // }