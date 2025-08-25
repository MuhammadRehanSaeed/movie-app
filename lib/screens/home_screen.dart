import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_app/model/moviemodel.dart';
import 'package:movie_app/screens/deatil_screen.dart';
import 'package:movie_app/service/api_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService _apiService = ApiService();
  late Future<List<MovieModel>> _movies;

  List<MovieModel> _allMovies = [];
  List<MovieModel> _filteredMovies = [];

  @override
  void initState() {
    super.initState();
    _movies = _apiService.fetchMovie();
  }

  void _filterMovies(String query) {
    if (query.isEmpty) {
      setState(() {
        _filteredMovies = _allMovies;
      });
    } else {
      setState(() {
        _filteredMovies = _allMovies
            .where((movie) =>
                (movie.title ?? "")
                    .toLowerCase()
                    .contains(query.toLowerCase()) ||
                (movie.year?.toString() ?? "").contains(query))
            .toList();
      });
    }
  }

  Widget _buildHorizontalSection(String title, List<MovieModel> movies) {
    if (movies.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 200,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: movies.length,
              itemBuilder: (context, index) {
                final movie = movies[index];
                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailScreen(movie: movie),
                      ),
                    );
                  },
                  child: Container(
                    width: 140,
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: movie.image != null
                                ? Image.network(
                                    movie.image!,
                                    fit: BoxFit.cover,
                                    width: double.infinity,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        color: Colors.grey[700],
                                        child: const Icon(Icons.broken_image,
                                            color: Colors.white, size: 40),
                                      );
                                    },
                                  )
                                : Container(
                                    color: Colors.grey[700],
                                    child: const Icon(Icons.movie,
                                        size: 40, color: Colors.white),
                                  ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          movie.title ?? "No Title",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVerticalSection(String title, List<MovieModel> movies) {
    if (movies.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),

          ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: movies.length,
            itemBuilder: (context, index) {
              final movie = movies[index];
              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailScreen(movie: movie),
                    ),
                  );
                },
                child: Card(
                  color: const Color(0xFF3A3F47),
                  margin:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  child: ListTile(
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    leading: SizedBox(
                      width: 60, // <- bigger
                      height: 90, // <- bigger
                      child: movie.thumbnail != null
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: Image.network(
                                movie.thumbnail!,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    color: Colors.grey[700],
                                    child: const Icon(Icons.broken_image,
                                        color: Colors.white, size: 40),
                                  );
                                },
                              ),
                            )
                          : Container(
                              color: Colors.grey[700],
                              child:
                                  const Icon(Icons.movie, color: Colors.white),
                            ),
                    ),
                    title: Text(
                      movie.title ?? "No Title",
                      style: GoogleFonts.poppins(
                          color: Colors.white, fontWeight: FontWeight.w500),
                    ),
                    subtitle: Text(
                      "Year: ${movie.year ?? "Unknown"}",
                      style:
                          GoogleFonts.poppins(color: Colors.grey, fontSize: 13),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.grey[800],
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        onChanged: _filterMovies,
        style: GoogleFonts.poppins(color: Colors.white),
        decoration: InputDecoration(
          hintText: "Search movies",
          hintStyle: GoogleFonts.poppins(color: Colors.grey, fontSize: 14),
          border: InputBorder.none,
          icon: const Icon(Icons.search, color: Colors.grey),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF242A32),
      body: FutureBuilder<List<MovieModel>>(
        future: _movies,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
                child: CircularProgressIndicator(color: Colors.white));
          } else if (snapshot.hasError) {
            return Center(
                child: Text("Error: ${snapshot.error}",
                    style: GoogleFonts.poppins(color: Colors.white)));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
                child: Text("No movies found",
                    style: GoogleFonts.poppins(color: Colors.white)));
          } else {
            if (_allMovies.isEmpty) {
              _allMovies = snapshot.data!;
              _filteredMovies = _allMovies;
            }

            final trending = _filteredMovies.take(10).toList();
            final topRated = _filteredMovies.skip(10).take(10).toList();
            final classics = _filteredMovies.skip(20).take(5).toList();

            return SingleChildScrollView(
              padding: const EdgeInsets.only(top: 40, bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      "What do you want to watch?",
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  _buildSearchBar(),
                  _buildHorizontalSection("Trending Movies", trending),
                  _buildHorizontalSection("Top Rated", topRated),
                  _buildVerticalSection("Classics", classics),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}
