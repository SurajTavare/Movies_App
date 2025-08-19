import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/movies_provider.dart';

class MoviesCard extends StatelessWidget {
  final String ImageUrl;
  final String release_date;
  final String title;

  const MoviesCard({
    super.key,
    required this.ImageUrl,
    required this.release_date,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color(0xFF4A148C),
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(16)),
      child:   Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 150,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              image: DecorationImage(fit: BoxFit.cover, image: NetworkImage(ImageUrl)),
            ),
          ),
          SizedBox(height: 20),
          Center(
            child: Text(
              title,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          SizedBox(height: 15),
          Center(
            child: Text("Release Date:\n${release_date}",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,),
            ),
          ),
        ],
      ),
    );
  }
}
