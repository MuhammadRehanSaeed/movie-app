import 'package:movie_app/model/moviemodel.dart';

class WatchlistManager {
  static final List<MovieModel> _watchlist = [];

  static List<MovieModel> get watchlist => _watchlist;

  static void toggleWatchlist(MovieModel movie) {
    if (_watchlist.contains(movie)) {
      _watchlist.remove(movie);
    } else {
      _watchlist.add(movie);
    }
  }

  static bool isInWatchlist(MovieModel movie) {
    return _watchlist.contains(movie);
  }
}
