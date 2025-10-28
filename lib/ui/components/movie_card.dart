import 'package:flutter/material.dart';
import '../../app/models/movie.dart';

class MovieCard extends StatelessWidget {
  final Movie movie;

  const MovieCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(0),
          width: 90,
          height: 120,
          decoration: BoxDecoration( image: DecorationImage(image: NetworkImage(movie.getPosterImage())), color: Colors.black, borderRadius: BorderRadius.circular(8)),
          margin: const EdgeInsets.only(right: 16),
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text(movie.title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),),
            ),
            Text("Lançamento: ${movie.releaseDate}", style: TextStyle(color: Color(0xFFA5A5A5)),),
          ],
        ),
      ],
    );
  }
}
