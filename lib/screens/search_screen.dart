import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_app/model/moviemodel.dart';
import 'package:movie_app/screens/deatil_screen.dart';
import 'package:movie_app/service/api_service.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final ApiService _apiService = ApiService();
  final TextEditingController _searchController = TextEditingController();

  late Future<List<MovieModel>> _movies;
  String _searchQuery = "";

  @override
  void initState() {
    super.initState();
    _movies = _apiService.fetchMovie();
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text.trim().toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Widget _buildSearchBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.grey[800],
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        controller: _searchController,
        style: const TextStyle(color: Colors.white),
        decoration: const InputDecoration(
          hintText: "Search movies",
          hintStyle: TextStyle(color: Colors.grey),
          border: InputBorder.none,
          icon: Icon(Icons.search, color: Colors.grey),
        ),
      ),
    );
  }

  Widget _buildGridResults(List<MovieModel> results) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3, // 3 posters per row (Netflix-style)
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.6, // makes posters taller than wide
      ),
      itemCount: results.length,
      itemBuilder: (context, index) {
        final movie = results[index];
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => DetailScreen(movie: movie),
              ),
            );
          },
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
              const SizedBox(height: 4),
              Text(
                movie.title ?? "No Title",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF242A32),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSearchBar(),
            Expanded(
              child: FutureBuilder<List<MovieModel>>(
                future: _movies,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                        child: CircularProgressIndicator(color: Colors.white));
                  } else if (snapshot.hasError) {
                    return Center(
                      child: Text(
                        "Error: ${snapshot.error}",
                        style: GoogleFonts.poppins(color: Colors.white),
                      ),
                    );
                  } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return Center(
                      child: Text(
                        "No movies found",
                        style: GoogleFonts.poppins(color: Colors.white),
                      ),
                    );
                  } else {
                    final movies = snapshot.data!;
                    final searchResults = movies
                        .where((m) =>
                            m.title?.toLowerCase().contains(_searchQuery) ??
                            false)
                        .toList();

                    if (_searchQuery.isEmpty) {
                      return Center(
                        child: Text(
                          "Start typing to search...",
                          style: GoogleFonts.poppins(
                              fontSize: 16, color: Colors.grey),
                        ),
                      );
                    }

                    if (searchResults.isEmpty) {
                      return Center(
                        child: Text(
                          "No results found",
                          style: GoogleFonts.poppins(color: Colors.white),
                        ),
                      );
                    }

                    return _buildGridResults(searchResults);
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
