import 'package:flutter/material.dart';
import 'destination_view_model.dart';
import 'destination_card.dart';
import 'destination_detail_page.dart';
class DestinationListPage extends StatefulWidget {
  final DestinationViewModel viewModel;
  const DestinationListPage({super.key, required this.viewModel});
  @override
  State<DestinationListPage> createState() => _DestinationListPageState();
}
class _DestinationListPageState extends State<DestinationListPage> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.load();
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Destinos')),
    body: SafeArea(child: ListenableBuilder(listenable: widget.viewModel,
      builder: (context, child) {
        final model = widget.viewModel;
        if (model.isLoading) return const Center(child: CircularProgressIndicator());
        if (model.errorMessage != null) {
          return Center(child: Padding(padding: const EdgeInsets.all(24),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Text(model.errorMessage!, textAlign: TextAlign.center),
              const SizedBox(height: 16),
              FilledButton(onPressed: model.load, child: const Text('Reintentar')),
            ])));
        }
        return Column(children: [
          if (model.fromCache) Padding(padding: const EdgeInsets.all(12),
            child: Text('Mostrando destinos guardados.',
              style: Theme.of(context).textTheme.bodyMedium)),
          Expanded(child: model.destinations.isEmpty
            ? const Center(child: Text('No hay destinos disponibles.'))
            : ListView.builder(padding: const EdgeInsets.all(12),
              itemCount: model.destinations.length,
              itemBuilder: (context, index) {
                final destination = model.destinations[index];
                return DestinationCard(destination: destination,
                  onTap: () => Navigator.push(context, MaterialPageRoute<void>(
                    builder: (_) => DestinationDetailPage(destination: destination))));
              })),
        ]);
      })),
  );
}
