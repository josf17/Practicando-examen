import 'package:flutter/material.dart';
import '../domain/destination.dart';
import 'destination_image.dart';
class DestinationDetailPage extends StatelessWidget {
  final Destination destination;
  const DestinationDetailPage({super.key, required this.destination});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Detalle del destino')),
    body: SafeArea(child: SingleChildScrollView(padding: const EdgeInsets.all(24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        DestinationImage(url: destination.image, height: 260),
        const SizedBox(height: 24),
        Text(destination.title, style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 16),
        Text('País: ${destination.country}'), Text('Ciudad: ${destination.city}'),
        Text('Tipo: ${destination.type}'),
        Text('Mejor temporada: ${destination.bestSeason}'),
        Text('Duración: ${destination.duration}'), Text('Precio: ${destination.price}'),
        Text('Calificación: ${destination.rating}'),
        const SizedBox(height: 24),
        Text('Sinopsis', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8), Text(destination.synopsis),
        const SizedBox(height: 24),
        Text('Puntos destacados', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        for (final highlight in destination.highlights)
          Padding(padding: const EdgeInsets.only(bottom: 8), child: Text('• $highlight')),
      ]))),
  );
}
