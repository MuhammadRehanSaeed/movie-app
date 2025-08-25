import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_app/helper/watchlist_manager.dart';
import 'package:movie_app/screens/deatil_screen.dart';

class WatchlistScreen extends StatefulWidget {
  const WatchlistScreen({super.key});

  @override
  State<WatchlistScreen> createState() => _WatchlistScreenState();
}

class _WatchlistScreenState extends State<WatchlistScreen> {
  @override
  Widget build(BuildContext context) {
    final movies = WatchlistManager.watchlist;

    return Scaffold(
      backgroundColor: const Color(0xFF242A32),
      appBar: AppBar(
        backgroundColor: const Color(0xFF242A32),
        elevation: 0,
        title: Text(
          "My Watchlist",
          style: GoogleFonts.poppins(
              color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: movies.isEmpty
          ? Center(
              child: Text(
                "No movies in your watchlist.",
                style: GoogleFonts.poppins(color: Colors.white70, fontSize: 16),
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(12.0),
              child: ListView.builder(
                itemCount: movies.length,
                itemBuilder: (context, index) {
                  final movie = movies[index];
                  return GestureDetector(
                    onTap: () async {
                      // Navigate to DetailScreen and refresh on return
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailScreen(movie: movie),
                        ),
                      );
                      setState(() {}); // rebuild to reflect changes
                    },
                    child: Card(
                      color: const Color(0xFF2E343D),
                      margin: const EdgeInsets.symmetric(
                          vertical: 8, horizontal: 4),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Row(
                          children: [
                            // Poster
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: movie.image != null
                                  ? Image.network(
                                      movie.image!,
                                      width: 100,
                                      height: 150,
                                      fit: BoxFit.cover,
                                      errorBuilder:
                                          (context, error, stackTrace) =>
                                              Container(
                                        color: Colors.grey[700],
                                        width: 100,
                                        height: 150,
                                        child: const Icon(
                                          Icons.broken_image,
                                          color: Colors.white,
                                          size: 40,
                                        ),
                                      ),
                                    )
                                  : Container(
                                      color: Colors.grey[700],
                                      width: 100,
                                      height: 150,
                                      child: const Icon(
                                        Icons.movie,
                                        color: Colors.white,
                                        size: 40,
                                      ),
                                    ),
                            ),
                            const SizedBox(width: 16),

                            // Movie Info
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    movie.title ?? "No Title",
                                    style: GoogleFonts.poppins(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Row(
                                    children: [
                                      Icon(Icons.calendar_today,
                                          color: Colors.grey, size: 14),
                                      const SizedBox(width: 4),
                                      Text(
                                        movie.year.toString(),
                                        style: GoogleFonts.poppins(
                                            color: Colors.grey, fontSize: 12),
                                      ),
                                      const SizedBox(width: 12),
                                      Icon(Icons.star,
                                          color: Colors.amber, size: 14),
                                      const SizedBox(width: 4),
                                      Text(
                                        "4.8", // placeholder rating
                                        style: GoogleFonts.poppins(
                                            color: Colors.white, fontSize: 12),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    movie.description != null
                                        ? movie.description!.length > 80
                                            ? "${movie.description!.substring(0, 80)}..."
                                            : movie.description!
                                        : "No description available.",
                                    style: GoogleFonts.poppins(
                                        color: Colors.white70, fontSize: 12),
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    children: [
                                      OutlinedButton.icon(
                                        onPressed: () {
                                          WatchlistManager.toggleWatchlist(
                                              movie);
                                          setState(() {});
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(SnackBar(
                                            content: Text(
                                              WatchlistManager.isInWatchlist(
                                                      movie)
                                                  ? "Added to Watchlist"
                                                  : "Removed from Watchlist",
                                            ),
                                          ));
                                        },
                                        icon: Icon(
                                          WatchlistManager.isInWatchlist(movie)
                                              ? Icons.bookmark
                                              : Icons.bookmark_border,
                                          color: Colors.white,
                                        ),
                                        label: Text(
                                          "Watchlist",
                                          style: GoogleFonts.poppins(
                                              color: Colors.white,
                                              fontSize: 12),
                                        ),
                                        style: OutlinedButton.styleFrom(
                                          side: const BorderSide(
                                              color: Colors.white70),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 6, horizontal: 12),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      ElevatedButton.icon(
                                        onPressed: () {},
                                        icon: const Icon(Icons.play_arrow,
                                            color: Colors.white, size: 16),
                                        label: Text(
                                          "Play",
                                          style: GoogleFonts.poppins(
                                              color: Colors.white,
                                              fontSize: 12),
                                        ),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.redAccent,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 6, horizontal: 12),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}
