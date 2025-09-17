class MovieList {
  int? page;
  List<Movie>? movies;
  int? totalPages;
  int? totalMovie;

  MovieList({this.page, this.movies, this.totalPages, this.totalMovie});

  factory MovieList.fromJson(Map<String, dynamic> json) {
    MovieList movie_list = MovieList();
    movie_list.page = json['page'];
    if (json['results'] != null) {
      movie_list.movies = <Movie>[];
      json['results'].forEach((v) {
        movie_list.movies!.add(Movie.fromJson(v));
      });
    }
    movie_list.totalPages = json['total_pages'];
    movie_list.totalMovie = json['total_results'];
    return movie_list;
  }
}

class Movie {
  bool? adult;
  String? backdropPath;
  List<int>? genreIds;
  int? id;
  String? originalLanguage;
  String? originalTitle;
  String? overview;
  double? popularity;
  String? posterPath;
  String? releaseDate;
  String? title;
  bool? video;
  double? voteAverage;
  int? voteCount;

  Movie({
    this.adult,
    this.backdropPath,
    this.genreIds,
    this.id,
    this.originalLanguage,
    this.originalTitle,
    this.overview,
    this.popularity,
    this.posterPath,
    this.releaseDate,
    this.title,
    this.video,
    this.voteAverage,
    this.voteCount,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    Movie movie = Movie();
    movie.adult = json['adult'];
    movie.backdropPath = json['backdrop_path'];
    movie.genreIds = json['genre_ids'].cast<int>();
    movie.id = json['id'];
    movie.originalLanguage = json['original_language'];
    movie.originalTitle = json['original_title'];
    movie.overview = json['overview'];
    movie.popularity = json['popularity'];
    movie.posterPath = json['poster_path'];
    movie.releaseDate = json['release_date'];
    movie.title = json['title'];
    movie.video = json['video'];
    movie.voteAverage = json['vote_average'];
    movie.voteCount = json['vote_count'];

    return movie;
  }
}
