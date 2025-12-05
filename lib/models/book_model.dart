class BookModel {
  final int id;
  final String title;
  final String overview;
  final String publisher;
  final String status;
  final double voteAverage;
  final String posterPath;

  double userRating;
  String userReview;

  BookModel({
    required this.id,
    required this.title,
    required this.overview,
    required this.publisher,
    required this.status,
    required this.voteAverage,
    required this.posterPath,
    this.userRating = 0.0,
    this.userReview = "",
  });
}

class Rekomendasi {
  final String title;
  final String author;
  final String posterPath;
  String status;

  Rekomendasi({
    required this.title,
    required this.author,
    required this.posterPath,
    required this.status,
  });
}


