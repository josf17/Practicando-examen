import 'package:flutter/material.dart';
import '../domain/movie.dart';
import 'home_view_model.dart';
import 'movie_poster.dart';
class MovieDetailPage extends StatelessWidget {
  final Movie movie;
  final HomeViewModel viewModel;
  const MovieDetailPage({super.key, required this.movie, required this.viewModel});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Detalle de película')),
    body: ListenableBuilder(listenable: viewModel, builder: (context, child) =>
      SingleChildScrollView(padding: const EdgeInsets.all(24),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Center(child: MoviePoster(url: movie.poster, width: 220, height: 320)),
          const SizedBox(height: 24),
          Text(movie.title, style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 16),
          Text('Director: ${movie.director}'),
          Text('Año: ${movie.year}'), Text('Género: ${movie.genre}'),
          Text('Rating: ${movie.rating.toStringAsFixed(1)}'),
          const SizedBox(height: 16), Text(movie.description),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: viewModel.isUpdatingFavorite ? null : () async {
              final success = await viewModel.toggleFavoriteMovie(movie);
              if (!success && context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                  content: Text('No se pudo actualizar el favorito.')));
              }
            },
            icon: Icon(viewModel.isFavorite(movie.id) ? Icons.favorite : Icons.favorite_border),
            label: Text(viewModel.isFavorite(movie.id) ? 'Quitar de favoritos' : 'Marcar como favorita'),
          ),
        ]))),
  );
}
