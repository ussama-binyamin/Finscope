import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../providers/market_providers.dart';

class MarketDetailScreen extends ConsumerWidget {
  final String symbol;

  const MarketDetailScreen({
    super.key,
    required this.symbol,
  });

  Future<void> _openSource(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  IconData _getIcon(String symbol) {
    switch (symbol.toLowerCase()) {
      case 'gold':
        return Icons.workspace_premium;
      case 'silver':
        return Icons.brightness_5;
      case 'usd':
        return Icons.attach_money;
      case 'sar':
        return Icons.currency_exchange;
      case 'aed':
        return Icons.payments_outlined;
      default:
        return Icons.trending_up;
    }
  }

  Color _getAccent(String symbol) {
    switch (symbol.toLowerCase()) {
      case 'gold':
        return const Color(0xFFF5C542);
      case 'silver':
        return const Color(0xFFB0BEC5);
      case 'usd':
        return const Color(0xFF00E676);
      case 'sar':
        return const Color(0xFF4CAF50);
      case 'aed':
        return const Color(0xFF3B82F6);
      default:
        return const Color(0xFF00E676);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final marketAsync = ref.watch(marketDetailProvider(symbol));
    final accent = _getAccent(symbol);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Market Detail'),
        centerTitle: true,
      ),
      body: marketAsync.when(
        data: (item) => SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: const Color(0xFF121A2B),
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: Colors.white10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: accent.withOpacity(0.15),
                      child: Icon(
                        _getIcon(item.symbol),
                        color: accent,
                        size: 28,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      item.title,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      item.displayRate,
                      style: TextStyle(
                        color: accent,
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item.secondaryRate,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.white70,
                      ),
                    ),
                    if (item.tertiaryRate.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text(
                        item.tertiaryRate,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white60,
                        ),
                      ),
                    ],
                    const SizedBox(height: 14),
                    Text(
                      item.country,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.white54,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'About',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: const Color(0xFF121A2B),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: Colors.white10),
                ),
                child: Text(
                  item.description.isEmpty
                      ? 'No description available.'
                      : item.description,
                  style: const TextStyle(
                    fontSize: 15,
                    height: 1.5,
                    color: Colors.white70,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Market Info',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              _InfoTile(
                title: 'Source',
                value: item.sourceName,
              ),
              _InfoTile(
                title: 'Last Updated',
                value: item.lastUpdated,
              ),
              _InfoTile(
                title: 'Region',
                value: item.country,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => _openSource(item.sourceUrl),
                  icon: const Icon(Icons.open_in_new),
                  label: const Text('Open Official Source'),
                ),
              ),
            ],
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Text('Error: $e'),
          ),
        ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final String title;
  final String value;

  const _InfoTile({
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(title),
        subtitle: Text(value),
      ),
    );
  }
}
