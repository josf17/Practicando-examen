import 'package:flutter/material.dart';
class DestinationImage extends StatelessWidget {
  final String url;
  final double height;
  const DestinationImage({super.key, required this.url, this.height = 200});
  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(16),
    child: Image.network(url, width: double.infinity, height: height, fit: BoxFit.cover,
      errorBuilder: (_, error, stack) => SizedBox(width: double.infinity, height: height,
        child: ColoredBox(color: Theme.of(context).colorScheme.surfaceContainerHighest,
          child: const Center(child: Icon(Icons.landscape_outlined, size: 64))))),
  );
}
