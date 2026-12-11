import 'package:flutter/material.dart';
class MoviePoster extends StatelessWidget {
  final String url;
  final double width;
  final double height;
  const MoviePoster({super.key, required this.url, this.width = 88, this.height = 128});
  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(12),
    child: Image.network(url, width: width, height: height, fit: BoxFit.cover,
      errorBuilder: (_, error, stack) => SizedBox(width: width, height: height,
        child: const ColoredBox(color: Color(0xFFE7E5EF),
          child: Icon(Icons.movie_outlined, size: 40)))),
  );
}
