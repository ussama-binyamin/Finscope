import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/opportunity_providers.dart';
import '../providers/saved_provider.dart';
import '../widgets/opportunity_card.dart';

class SavedScreen extends ConsumerWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final savedIds = ref.watch(savedProvider);
    final opportunities = ref.watch(opportunitiesProvider);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('Saved', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Your bookmarked finance paths.'),
          const SizedBox(height: 18),
          opportunities.when(
            data: (items) {
              final savedItems = items.where((item) => savedIds.contains(item.id)).toList();
              if (savedItems.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.all(40),
                  child: Center(child: Text('No saved opportunities yet.')),
                );
              }
              return Column(
                children: savedItems
                    .map((item) => OpportunityCard(
                          opportunity: item,
                          onTap: () => context.push('/detail/${item.id}'),
                        ))
                    .toList(),
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text('Error: $e'),
          ),
        ],
      ),
    );
  }
}
