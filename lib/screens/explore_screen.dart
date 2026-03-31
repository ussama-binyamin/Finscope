import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/opportunity_providers.dart';
import '../widgets/filter_chip_row.dart';
import '../widgets/opportunity_card.dart';

class ExploreScreen extends ConsumerStatefulWidget {
  const ExploreScreen({super.key});

  @override
  ConsumerState<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends ConsumerState<ExploreScreen> {
  String selectedFilter = 'All';
  final filters = const ['All', 'Beginner', 'Low Risk', 'Creative', 'High Risk'];

  @override
  Widget build(BuildContext context) {
    final opportunities = ref.watch(opportunitiesProvider);
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('Explore Opportunities', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Filter the best paths based on risk, difficulty, and style.'),
          const SizedBox(height: 16),
          FilterChipRow(
            filters: filters,
            selected: selectedFilter,
            onSelected: (value) => setState(() => selectedFilter = value),
          ),
          const SizedBox(height: 18),
          opportunities.when(
            data: (items) {
              final filtered = items.where((item) {
                switch (selectedFilter) {
                  case 'Beginner':
                    return item.difficulty.toLowerCase().contains('beginner');
                  case 'Low Risk':
                    return item.riskLevel.toLowerCase().contains('low');
                  case 'Creative':
                    return item.category.toLowerCase().contains('etsy') || item.category.toLowerCase().contains('print');
                  case 'High Risk':
                    return item.riskLevel.toLowerCase().contains('high');
                  default:
                    return true;
                }
              }).toList();
              return Column(
                children: filtered
                    .map((item) => OpportunityCard(
                          opportunity: item,
                          onTap: () => context.push('/detail/${item.id}'),
                        ))
                    .toList(),
              );
            },
            loading: () => const Center(child: Padding(
              padding: EdgeInsets.all(30),
              child: CircularProgressIndicator(),
            )),
            error: (e, _) => Text('Error: $e'),
          ),
        ],
      ),
    );
  }
}
