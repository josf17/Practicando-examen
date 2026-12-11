import 'package:easy_movie/core/service_locator.dart';
import 'package:easy_movie/main.dart';
import 'package:easy_movie/features/home/domain/movie.dart';
import 'package:easy_movie/features/home/domain/movie_repository.dart';
import 'package:easy_movie/features/home/application/get_movies_use_case.dart';
import 'package:easy_movie/features/home/presentation/home_view_model.dart';
import 'package:easy_movie/features/favorites/domain/favorite_repository.dart';
import 'package:easy_movie/features/favorites/application/get_favorites_use_case.dart';
import 'package:easy_movie/features/favorites/application/toggle_favorite_use_case.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

const sample = Movie(id: 1, title: 'Sample movie', poster: 'https://example.com/poster.jpg',
  director: 'Sample director', year: 2026, genre: 'Drama', description: 'Synopsis', rating: 8.5);
class Catalog implements MovieRepository {
  @override
  Future<List<Movie>> getMovies() async => [sample];
}
class Favorites implements FavoriteRepository {
  final List<Movie> movies = [];
  @override
  Future<List<Movie>> getFavorites() async => List.of(movies);
  @override
  Future<void> addFavorite(Movie movie) async { movies.add(movie); }
  @override
  Future<void> removeFavorite(int id) async { movies.removeWhere((movie) => movie.id == id); }
}
void main() {
  testWidgets('onboarding, details, favorites, deletion and back navigation', (tester) async {
    final favorites = Favorites();
    final model = HomeViewModel(
      getMovies: GetMoviesUseCase(repository: Catalog()),
      getFavorites: GetFavoritesUseCase(repository: favorites),
      toggleFavorite: ToggleFavoriteUseCase(repository: favorites));
    getIt.registerSingleton<HomeViewModel>(model);
    addTearDown(() async { await getIt.reset(); model.dispose(); });
    await tester.pumpWidget(const MainApp());
    expect(find.text('Bienvenido a EasyMovie'), findsOneWidget);
    await tester.tap(find.text('Continuar'));
    await tester.pumpAndSettle();
    expect(find.text('Sample movie'), findsOneWidget);
    expect(tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex, 0);
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    expect(navigator.canPop(), isFalse);
    await tester.tap(find.text('Sample movie'));
    await tester.pumpAndSettle();
    expect(find.text('Director: Sample director'), findsOneWidget);
    expect(find.text('Género: Drama'), findsOneWidget);
    expect(find.text('Synopsis'), findsOneWidget);
    await tester.ensureVisible(find.text('Marcar como favorita'));
    await tester.tap(find.text('Marcar como favorita'));
    await tester.pumpAndSettle();
    expect(find.text('Quitar de favoritos'), findsOneWidget);
    await tester.tap(find.text('Quitar de favoritos'));
    await tester.pumpAndSettle();
    expect(find.text('Marcar como favorita'), findsOneWidget);
    await tester.tap(find.text('Marcar como favorita'));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Sample movie'), findsOneWidget);
    await tester.tap(find.text('Favoritos'));
    await tester.pumpAndSettle();
    expect(find.text('Sample movie'), findsOneWidget);
    await tester.tap(find.byTooltip('Eliminar de favoritos'));
    await tester.pumpAndSettle();
    expect(find.text('Aún no tienes películas favoritas.'), findsOneWidget);
    expect(await favorites.getFavorites(), isEmpty);
  });
}
