import 'dart:convert';
import 'package:catalogo_app/model/movie.dart';
import 'package:http/http.dart' as http;

class ControllerMovie {
  final baseURL = 'https://ghibliapi.vercel.app/films';

  late final List<Movie> _movies = [];

  Future<List<Movie>> fetchFilms() async {
    final response = await http.get(Uri.parse(baseURL));

    final decodedJson = jsonDecode(response.body);

    for (var e in (decodedJson as List)) {
      final jsonMovie = e as Map<String, dynamic>;

      final movie = Movie(
        id: jsonMovie['id'].toString(),
        title: jsonMovie['title'],
        image: jsonMovie['image'] ?? jsonMovie['movie_banner'],
      );

      _movies.add(movie);
    }

    return  _movies;
  }

  List<Movie> search(String movieName) {
    if (movieName.isEmpty) return _movies;
    return _movies
        .where((m) => m.title.toLowerCase().contains(movieName.toLowerCase()))
        .toList();
  }

  void addMovie(Movie movie) {
    _movies.add(movie);
  }
}