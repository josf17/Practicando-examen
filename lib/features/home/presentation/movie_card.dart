import 'package:flutter/material.dart';
import '../domain/movie.dart';
import 'movie_poster.dart';
class MovieCard extends StatelessWidget {
  final Movie movie;
  final VoidCallback onTap;
  final VoidCallback? onRemove;
  final bool isBusy;
  const MovieCard({super.key, required this.movie, required this.onTap,
    this.onRemove, this.isBusy = false});
  @override
  Widget build(BuildContext context) => Card(clipBehavior: Clip.antiAlias,
    child: InkWell(onTap: onTap, child: Padding(padding: const EdgeInsets.all(12),
      child: Row(children: [
        MoviePoster(url: movie.poster),
        const SizedBox(width: 16),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(movie.title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8), Text('Año: ${movie.year}'),
          const SizedBox(height: 8), Text('★ ${movie.rating.toStringAsFixed(1)}'),
        ])),
        if (onRemove != null) IconButton(tooltip: 'Eliminar de favoritos',
          onPressed: isBusy ? null : onRemove, icon: const Icon(Icons.delete_outline)),
      ]))),
  );
}
