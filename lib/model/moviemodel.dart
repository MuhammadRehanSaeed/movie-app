class MovieModel {
  final int? rank;
  final String? title;
  final String? description;
  final String? image;
  final String? bigImage;
  final List<String>? genre;
  final String? thumbnail;
  final String? rating;
  final String? id;
  final int? year;
  final String? imdbid;
  final String? imdbLink;

  const MovieModel({
    this.rank,
    this.title,
    this.description,
    this.image,
    this.bigImage,
    this.genre,
    this.thumbnail,
    this.rating,
    this.id,
    this.year,
    this.imdbid,
    this.imdbLink,
  });

  /// Factory constructor for creating a new `MovieModel` from JSON
  factory MovieModel.fromJson(Map<String, dynamic> json) {
    return MovieModel(
      rank: json['rank'] as int?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      image: json['image'] as String?,
      bigImage: json['big_image'] as String?,
      genre:
          (json['genre'] as List<dynamic>?)?.map((e) => e.toString()).toList(),
      thumbnail: json['thumbnail'] as String?,
      rating: json['rating'] as String?,
      id: json['id'] as String?,
      year: json['year'] as int?,
      imdbid: json['imdbid'] as String?,
      imdbLink: json['imdb_link'] as String?,
    );
  }

  /// Convert `MovieModel` instance to JSON
  Map<String, dynamic> toJson() {
    return {
      'rank': rank,
      'title': title,
      'description': description,
      'image': image,
      'big_image': bigImage,
      'genre': genre,
      'thumbnail': thumbnail,
      'rating': rating,
      'id': id,
      'year': year,
      'imdbid': imdbid,
      'imdb_link': imdbLink,
    };
  }
}
