import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:movie_app/model/moviemodel.dart';

class ApiService {
  Future<List<MovieModel>> fetchMovie() async {
    final url = Uri.parse("https://imdb-top-100-movies.p.rapidapi.com/");

    final response = await http.get(
      url,
      headers: {
        'X-RapidAPI-Key': '09fb646e69mshe740836a8bb6057p1b13fcjsn50f5ea29316d',
        'X-RapidAPI-Host': 'imdb-top-100-movies.p.rapidapi.com',
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((movie) => MovieModel.fromJson(movie)).toList();
    } else {
      throw Exception("Failed to load movies");
    }
  }
}
