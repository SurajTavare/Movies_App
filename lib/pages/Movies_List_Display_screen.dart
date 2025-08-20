import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../component/movies_card.dart';
import '../providers/movies_provider.dart';

class MoviesListDisplay extends StatefulWidget {
  const MoviesListDisplay({super.key});

  @override
  State<MoviesListDisplay> createState() => _MoviesListDisplayState();
}

class _MoviesListDisplayState extends State<MoviesListDisplay> {
  TextEditingController searchController = TextEditingController();
  int selectedGenre = 28;
  String selectedLanguage = 'ta';
  bool _isdropDown = false;
  bool _isFocused = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final moviesDataProvider = context.read<moviesProvider>();
      moviesDataProvider.fetchGenre();
      moviesDataProvider.fetchMovies(
        selectedGenre: selectedGenre,
        selectedLanguage: selectedLanguage,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width= size.width;
    final height = size.height;
    final moviesDataProvider = context.watch<moviesProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text("Movie"),
        actions: [
          AnimatedContainer(
            duration: Duration(microseconds: 300),
            width: _isFocused ? 200 : 50,
            child: TextField(
              controller: searchController,
              textInputAction: TextInputAction.search,
              onSubmitted: (value){
                moviesDataProvider.fetchSearchMovies(value);
                _isFocused=false;
                searchController.clear();
              },

              decoration: InputDecoration(
                hintStyle: TextStyle(color: Colors.grey),
                hintText: _isFocused ? "Search..." : null,
                prefixIcon: _isFocused ? null : Icon(Icons.search, size: 30),
                suffixIcon: _isFocused
                    ? IconButton(onPressed: () {
                      moviesDataProvider.fetchSearchMovies(searchController.text);
                      searchController.clear();
                      FocusScope.of(context).unfocus();
                      setState(() {
                        _isFocused=false;
                      });
                }, icon: Icon(Icons.search,size: 30,))
                    : null,
                border: OutlineInputBorder(
                  borderSide: _isFocused ? BorderSide(width: 1) : BorderSide.none,
                  borderRadius: _isFocused ? BorderRadius.circular(40) : BorderRadius.circular(0),
                ),
              ),
              onTap: () {
                setState(() {
                  _isFocused =true;
                });
              },
            ),
          ),
        ],
      ),

      drawer: Drawer(
        elevation: 5,
        width: 230,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.horizontal(right: Radius.circular(40)),
        ),
        child: Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.deepPurple[700],
            borderRadius: BorderRadius.horizontal(right: Radius.circular(40)),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 10),
                Container(
                  padding: EdgeInsets.only(left: 25),
                  height: 80,
                  width: double.infinity,
                  alignment: Alignment.centerLeft,
                  decoration: BoxDecoration(color: Colors.deepPurple[700]),
                  child: Row(
                    children: [
                      Text("Genre", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
                      Spacer(),
                      IconButton(
                        tooltip: "language",
                        onPressed: () {
                          setState(() {
                            _isdropDown = !_isdropDown;
                          });
                        },
                        icon: _isdropDown
                            ? Icon(Icons.arrow_drop_up, color: Colors.white)
                            : Icon(Icons.arrow_drop_down, color: Colors.white),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.only(left: 25),
                    decoration: BoxDecoration(
                      color: Color(0xFF1A237E),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    width: double.infinity,
                    child: ListView.builder(
                      itemCount: moviesDataProvider.genre.length,
                      itemBuilder: (context, index) {
                        final genreName = moviesDataProvider.genre[index];
                        bool _isSelected = selectedGenre == genreName['id'];
                        return ListTile(
                          onTap: () {
                            setState(() {
                              selectedGenre = genreName['id'];
                            });
                            moviesDataProvider.fetchMovies(
                              selectedGenre: selectedGenre,
                              selectedLanguage: selectedLanguage,
                            );
                            moviesDataProvider.genre.removeAt(index);
                            moviesDataProvider.genre.insert(0, genreName);
                            Navigator.pop(context);
                          },
                          selected: _isSelected,
                          selectedColor: Colors.red,
                          title: Text(
                            genreName['name'],
                            style: TextStyle(
                              color: _isSelected ? null : Colors.white,
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          SizedBox(height: 5),
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: moviesDataProvider.genre.length,
              itemBuilder: (context, index) {
                final genreName = moviesDataProvider.genre[index];
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedGenre = genreName['id'];
                    });
                    moviesDataProvider.fetchMovies(
                      selectedGenre: selectedGenre,
                      selectedLanguage: selectedLanguage,
                    );
                    moviesDataProvider.genre.removeAt(index);
                    moviesDataProvider.genre.insert(0, genreName);
                    moviesDataProvider.fetchMovies(
                      selectedGenre: selectedGenre,
                      selectedLanguage: selectedLanguage,
                    );
                  },
                  child: Chip(
                    backgroundColor: selectedGenre == genreName['id'] ? Colors.red : null,
                    padding: EdgeInsets.symmetric(vertical: 0, horizontal: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    label: Text(genreName['name'], style: TextStyle(color: Colors.white)),
                  ),
                );
              },
            ),
          ),

          Expanded(
            child: moviesDataProvider.fliteredMovies.isNotEmpty
                ? GridView.builder(
                    itemCount: moviesDataProvider.fliteredMovies.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: width < 600 ? 2 : 4,
                      childAspectRatio: 0.5,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                    ),
                    itemBuilder: (context, index) {

                      final movie = moviesDataProvider.fliteredMovies[index];
                      final imageUrl = movie['poster_path'] == '' || movie['poster_path'] == null
                          ? 'https://as2.ftcdn.net/v2/jpg/12/66/10/29/1000_F_1266102982_ZnwpPxmQJ089ANmcTNJVC4Tk61zxb96b.jpg'
                          : "https://image.tmdb.org/t/p/w500${movie['poster_path']}";
                      return MoviesCard(
                        ImageUrl: imageUrl,
                        release_date: movie['release_date'],
                        title: movie['title'],
                      );
                    },
                  )
                : Center(
                    child: CircularProgressIndicator.adaptive(
                      strokeWidth: 6.0,
                      backgroundColor: Colors.white,
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
