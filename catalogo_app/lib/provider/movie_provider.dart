import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:catalogo_app/model/movie.dart';
import 'package:catalogo_app/controller/movie.dart';

class MovieNotifier extends StateNotifier<AsyncValue<List<Movie>>> {
  MovieNotifier() : super(const AsyncValue.loading());

  final controller = ControllerMovie();
  List<Movie> favorites = [];

  Future<void> fetchAll() async {
    try {
      final result = await controller.fetchFilms();
      state = AsyncValue.data(result);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  void search(String query) {
    try {
      final result = controller.search(query);
      state = AsyncValue.data(result);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  void addMovie(Movie movie) {
    controller.addMovie(movie);
    state = AsyncValue.data([...state.value!, movie]);
  }

  void toggleFavorite(Movie movie) {
    if (favorites.contains(movie)) {
      favorites.remove(movie);
    } else {
      favorites.add(movie);
    }
      state = AsyncValue.data([...state.value!]);
  }
}

final movieProvider = StateNotifierProvider<MovieNotifier, AsyncValue<List<Movie>>>(
        (ref) => MovieNotifier());