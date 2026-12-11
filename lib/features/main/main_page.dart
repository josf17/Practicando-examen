import 'package:flutter/material.dart';
import '../home/domain/movie.dart';
import '../home/presentation/home_view_model.dart';
import '../home/presentation/movie_card.dart';
import '../home/presentation/movie_detail_page.dart';
class MainPage extends StatefulWidget {
  final HomeViewModel viewModel;
  const MainPage({super.key, required this.viewModel});
  @override
  State<MainPage> createState() => _MainPageState();
}
class _MainPageState extends State<MainPage> {
  int selectedIndex = 0;
  @override
  void initState() {
    super.initState();
    widget.viewModel.load();
  }
  void openMovie(Movie movie) => Navigator.push(context,
    MaterialPageRoute<void>(builder: (_) => MovieDetailPage(movie: movie, viewModel: widget.viewModel)));
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('EasyMovie')),
    bottomNavigationBar: NavigationBar(selectedIndex: selectedIndex,
      onDestinationSelected: (index) => setState(() => selectedIndex = index),
      destinations: const [
        NavigationDestination(icon: Icon(Icons.movie_outlined), label: 'Películas'),
        NavigationDestination(icon: Icon(Icons.favorite_outline), label: 'Favoritos'),
      ]),
    body: SafeArea(child: ListenableBuilder(listenable: widget.viewModel,
      builder: (context, child) {
        final model = widget.viewModel;
        if (model.isLoading) return const Center(child: CircularProgressIndicator());
        final error = selectedIndex == 0 ? model.movieError : model.favoriteError;
        if (error != null) {
          return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(error), const SizedBox(height: 12),
            FilledButton(onPressed: model.load, child: const Text('Reintentar')),
          ]));
        }
        final movies = selectedIndex == 0 ? model.movies : model.favorites;
        if (movies.isEmpty) return Center(child: Text(selectedIndex == 0
          ? 'No hay películas disponibles.' : 'Aún no tienes películas favoritas.'));
        return ListView.builder(padding: const EdgeInsets.all(12),
          itemCount: movies.length, itemBuilder: (context, index) {
            final movie = movies[index];
            return MovieCard(movie: movie, onTap: () => openMovie(movie),
              isBusy: model.isUpdatingFavorite,
              onRemove: selectedIndex == 0 ? null : () async {
                final success = await model.toggleFavoriteMovie(movie);
                if (!success && context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                    content: Text('No se pudo eliminar el favorito.')));
                }
              });
          });
      })),
  );
}
