import 'package:flutter/material.dart';
import '../domain/destination.dart';
import 'destination_image.dart';
class DestinationCard extends StatelessWidget {
  final Destination destination;
  final VoidCallback onTap;
  const DestinationCard({super.key, required this.destination, required this.onTap});
  @override
  Widget build(BuildContext context) => Card(clipBehavior: Clip.antiAlias,
    child: InkWell(onTap: onTap, child: Padding(padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        DestinationImage(url: destination.image),
        const SizedBox(height: 16),
        Text(destination.title, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        Text('País: ${destination.country}'), Text('Ciudad: ${destination.city}'),
        Text('Tipo: ${destination.type}'),
      ]))),
  );
}
