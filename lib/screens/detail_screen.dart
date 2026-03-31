import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../providers/opportunity_providers.dart';
import '../providers/saved_provider.dart';

class DetailScreen extends ConsumerWidget {
  final int opportunityId;
  const DetailScreen({super.key, required this.opportunityId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detail = ref.watch(opportunityDetailProvider(opportunityId));
    final saved = ref.watch(savedProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Opportunity Details'),
        actions: [
          IconButton(
            onPressed: () => ref.read(savedProvider.notifier).toggle(opportunityId),
            icon: Icon(saved.contains(opportunityId) ? Icons.bookmark : Icons.bookmark_border),
          ),
        ],
      ),
      body: detail.when(
        data: (item) => ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(item.title, style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(item.shortDescription, style: const TextStyle(color: Colors.white70)),
            const SizedBox(height: 16),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _Badge(label: item.riskLevel),
                _Badge(label: item.difficulty),
                _Badge(label: item.capitalRequired),
              ],
            ),
            const SizedBox(height: 18),
            _Section(title: 'Overview', content: item.longDescription),
            _Section(title: 'Time Commitment', content: item.timeCommitment),
            _Section(title: 'Earning Model', content: item.earningModel),
            _Section(title: 'Pros', content: item.pros),
            _Section(title: 'Cons', content: item.cons),
            _Section(title: 'Step-by-step', content: item.steps),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () async {
                final uri = Uri.parse(item.officialUrl);
                if (await canLaunchUrl(uri)) {
                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00E676),
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              icon: const Icon(Icons.open_in_new),
              label: const Text('Visit Official Website'),
            ),
          ],
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final String content;
  const _Section({required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(content),
          ],
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String label;
  const _Badge({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF111B2E),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(label),
    );
  }
}
