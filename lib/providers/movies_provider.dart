import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart ' as http;
import '../secrate.dart';

class moviesProvider extends ChangeNotifier {
  List<dynamic> _genre = [];
  List<dynamic> _allMovies = [];
  List<dynamic> _searchMovies=[];
  List<dynamic> _fliteredMovies=[];


  List<dynamic> get genre => _genre;
  List<dynamic> get allMovies => _allMovies;
  List<dynamic> get searchMovies => _searchMovies;
  List<dynamic> get fliteredMovies => _fliteredMovies;

  void fetchGenre() async {
    final response = await http.get(
      Uri.parse("https://api.themoviedb.org/3/genre/movie/list?api_key=$apiKey&language=en-US"),
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      _genre = await data['genres'];
      notifyListeners();
    } else {
      throw Exception("Failed to fetch genre");
    }
  }

  void fetchMovies({required int selectedGenre, required String selectedLanguage}) async {
    final String apiUrl =
        "https://api.themoviedb.org/3/discover/movie?api_key=$apiKey&with_genres=$selectedGenre&with_original_language=$selectedLanguage";
        // "&sort_by=release_date.desc";
    final response = await http.get(Uri.parse(apiUrl));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      _allMovies = await data['results'];
      _fliteredMovies = _allMovies;
      notifyListeners();
    } else {
      throw Exception("Failed to fetch movies");
    }
  }

  void fetchSearchMovies(String query)  {
     _searchMovies =  _allMovies.where((movie) {
     return movie['title'].contains(query) || movie['overview'].contains(query);
   }).toList();
     if (_searchMovies.isNotEmpty){
       _fliteredMovies = _searchMovies;
     notifyListeners();
  }
}
}
