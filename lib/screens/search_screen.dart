import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../models/market_item.dart';
import '../models/opportunity.dart';
import '../providers/market_providers.dart';
import '../providers/opportunity_providers.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  String query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<MarketItem> _filterMarkets(List<MarketItem> items, String q) {
    if (q.trim().isEmpty) return items;

    final text = q.toLowerCase().trim();

    return items.where((item) {
      final title = item.title.toLowerCase();
      final symbol = item.symbol.toLowerCase();

      return title.contains(text) ||
          symbol.contains(text) ||
          (text == 'dollar' && symbol == 'usd') ||
          (text == 'riyal' && symbol == 'sar') ||
          (text == 'riyal rate' && symbol == 'sar') ||
          (text == 'dirham' && symbol == 'aed') ||
          (text == 'gold rate' && symbol == 'gold') ||
          (text == 'silver rate' && symbol == 'silver') ||
          (text == 'chandi' && symbol == 'silver');
    }).toList();
  }

  List<Opportunity> _filterOpportunities(List<Opportunity> items, String q) {
    if (q.trim().isEmpty) return items;

    final text = q.toLowerCase().trim();

    return items.where((item) {
      return item.title.toLowerCase().contains(text) ||
          item.category.toLowerCase().contains(text) ||
          item.shortDescription.toLowerCase().contains(text) ||
          item.longDescription.toLowerCase().contains(text) ||
          item.riskLevel.toLowerCase().contains(text) ||
          item.difficulty.toLowerCase().contains(text) ||
          item.earningModel.toLowerCase().contains(text);
    }).toList();
  }

  IconData _marketIcon(String symbol) {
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

  @override
  Widget build(BuildContext context) {
    final marketAsync = ref.watch(marketOverviewProvider);
    final opportunitiesAsync = ref.watch(opportunitiesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Search'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              autofocus: true,
              onChanged: (value) {
                setState(() {
                  query = value;
                });
              },
              decoration: const InputDecoration(
                hintText: 'Search gold, silver, dollar, trading, Etsy...',
                prefixIcon: Icon(Icons.search),
              ),
            ),
            const SizedBox(height: 18),
            Expanded(
              child: ListView(
                children: [
                  const Text(
                    'Market Results',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  marketAsync.when(
                    data: (items) {
                      final filtered = _filterMarkets(items, query);

                      if (filtered.isEmpty) {
                        return const Padding(
                          padding: EdgeInsets.only(bottom: 20),
                          child: Text('No market results found.'),
                        );
                      }

                      return Column(
                        children: filtered.map((item) {
                          return Card(
                            margin: const EdgeInsets.only(bottom: 12),
                            child: ListTile(
                              onTap: () =>
                                  context.push('/market/${item.symbol}'),
                              leading: CircleAvatar(
                                child: Icon(_marketIcon(item.symbol)),
                              ),
                              title: Text(item.title),
                              subtitle: Text(
                                '${item.displayRate}\n${item.secondaryRate}',
                              ),
                              isThreeLine: true,
                              trailing: const Icon(Icons.chevron_right),
                            ),
                          );
                        }).toList(),
                      );
                    },
                    loading: () => const Padding(
                      padding: EdgeInsets.all(16),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                    error: (e, _) => Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: Text('Market error: $e'),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Opportunity Results',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  opportunitiesAsync.when(
                    data: (items) {
                      final filtered = _filterOpportunities(items, query);

                      if (filtered.isEmpty) {
                        return const Text('No opportunity results found.');
                      }

                      return Column(
                        children: filtered.map((item) {
                          return Card(
                            margin: const EdgeInsets.only(bottom: 12),
                            child: ListTile(
                              onTap: () => context.push('/detail/${item.id}'),
                              leading: const CircleAvatar(
                                child: Icon(Icons.trending_up),
                              ),
                              title: Text(item.title),
                              subtitle: Text(item.shortDescription),
                              trailing: const Icon(Icons.chevron_right),
                            ),
                          );
                        }).toList(),
                      );
                    },
                    loading: () => const Padding(
                      padding: EdgeInsets.all(16),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                    error: (e, _) => Text('Opportunity error: $e'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
