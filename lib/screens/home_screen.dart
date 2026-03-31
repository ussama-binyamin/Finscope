// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';

// import '../providers/opportunity_providers.dart';
// import '../widgets/opportunity_card.dart';

// class HomeScreen extends ConsumerWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final opportunitiesAsync = ref.watch(opportunitiesProvider);
//     return SafeArea(
//       child: RefreshIndicator(
//         onRefresh: () async => ref.refresh(opportunitiesProvider.future),
//         child: ListView(
//           padding: const EdgeInsets.all(20),
//           children: [
//             const _Header(),
//             const SizedBox(height: 18),
//             TextField(
//               decoration: const InputDecoration(
//                 hintText: 'Search trading, Etsy, investing, dropshipping...',
//                 prefixIcon: Icon(Icons.search),
//               ),
//               readOnly: true,
//               onTap: () => DefaultTabController.of(context),
//             ),
//             const SizedBox(height: 18),
//             Container(
//               padding: const EdgeInsets.all(20),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(28),
//                 gradient: const LinearGradient(
//                   colors: [Color(0xFF00E676), Color(0xFF3B82F6)],
//                 ),
//               ),
//               child: const Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text('Discover your next finance path', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black)),
//                   SizedBox(height: 8),
//                   Text('Explore trading, investing, dropshipping, Etsy, crypto, and more — with official links and clear breakdowns.', style: TextStyle(color: Colors.black87)),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 24),
//             const Text('Trending Opportunities', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
//             const SizedBox(height: 14),
//             opportunitiesAsync.when(
//               data: (items) => Column(
//                 children: items.take(4).map((item) {
//                   return OpportunityCard(
//                     opportunity: item,
//                     onTap: () => context.push('/detail/${item.id}'),
//                   );
//                 }).toList(),
//               ),
//               loading: () => const Center(child: Padding(
//                 padding: EdgeInsets.all(24),
//                 child: CircularProgressIndicator(),
//               )),
//               error: (e, _) => Text('Error: $e'),
//             ),
//             const SizedBox(height: 10),
//             const Text('Quick Compare', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
//             const SizedBox(height: 12),
//             const _CompareTile(title: 'Trading vs Investing', subtitle: 'Fast action vs long-term wealth building'),
//             const _CompareTile(title: 'Etsy vs Dropshipping', subtitle: 'Creative selling vs store-based selling'),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _Header extends StatelessWidget {
//   const _Header();

//   @override
//   Widget build(BuildContext context) {
//     return const Row(
//       children: [
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text('Welcome back', style: TextStyle(color: Colors.white70)),
//               SizedBox(height: 4),
//               Text('FinScope', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
//             ],
//           ),
//         ),
//         CircleAvatar(
//           radius: 24,
//           backgroundColor: Color(0xFF121A2B),
//           child: Icon(Icons.notifications_none),
//         )
//       ],
//     );
//   }
// }

// class _CompareTile extends StatelessWidget {
//   final String title;
//   final String subtitle;
//   const _CompareTile({required this.title, required this.subtitle});

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       margin: const EdgeInsets.only(bottom: 12),
//       child: ListTile(
//         leading: const CircleAvatar(backgroundColor: Color(0xFF1A2438), child: Icon(Icons.compare_arrows)),
//         title: Text(title),
//         subtitle: Text(subtitle),
//         trailing: const Icon(Icons.chevron_right),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../models/market_item.dart';
import '../providers/market_providers.dart';
import '../providers/opportunity_providers.dart';
import '../widgets/opportunity_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final opportunitiesAsync = ref.watch(opportunitiesProvider);
    final marketAsync = ref.watch(marketOverviewProvider);

    return SafeArea(
      child: RefreshIndicator(
        onRefresh: () async {
          ref.refresh(opportunitiesProvider);
          ref.refresh(marketOverviewProvider);
        },
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const _Header(),
            const SizedBox(height: 18),
            TextField(
              decoration: const InputDecoration(
                hintText: 'Search gold, silver, dollar, trading, Etsy...',
                prefixIcon: Icon(Icons.search),
              ),
              readOnly: true,
              //onTap: ()

              onTap: () => context
                  .push('/search'), // later search screen route add karenge
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                gradient: const LinearGradient(
                  colors: [Color(0xFF00E676), Color(0xFF3B82F6)],
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Discover your next finance path',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Explore trading, investing, dropshipping, Etsy, crypto, and more — with official links and clear breakdowns.',
                    style: TextStyle(color: Colors.black87),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Live Market Snapshot',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 14),
            marketAsync.when(
              data: (items) => SizedBox(
                height: 220,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: items.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return _MarketCard(
                      item: item,
                      // onTap: () {
                      onTap: () => context.push('/market/${item.symbol}'),
                    );
                  },
                ),
              ),
              loading: () => const SizedBox(
                height: 215,
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (e, _) => SizedBox(
                height: 80,
                child: Center(
                  child: Text('Market error: $e'),
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Trending Opportunities',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 14),
            opportunitiesAsync.when(
              data: (items) => Column(
                children: items.take(4).map((item) {
                  return OpportunityCard(
                    opportunity: item,
                    onTap: () => context.push('/detail/${item.id}'),
                  );
                }).toList(),
              ),
              loading: () => const Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: CircularProgressIndicator(),
                ),
              ),
              error: (e, _) => Text('Error: $e'),
            ),
            const SizedBox(height: 10),
            const Text(
              'Quick Compare',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const _CompareTile(
              title: 'Trading vs Investing',
              subtitle: 'Fast action vs long-term wealth building',
            ),
            const _CompareTile(
              title: 'Etsy vs Dropshipping',
              subtitle: 'Creative selling vs store-based selling',
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Welcome back', style: TextStyle(color: Colors.white70)),
              SizedBox(height: 4),
              Text(
                'FinScope',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        // CircleAvatar(
        //   radius: 24,
        //   backgroundColor: Color(0xFF121A2B),
        //   child: Icon(Icons.notifications_none),
        // )
        InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: () => context.push('/notifications'),
          child: const CircleAvatar(
            radius: 24,
            backgroundColor: Color(0xFF121A2B),
            child: Icon(Icons.notifications_none),
          ),
        ),
      ],
    );
  }
}

class _MarketCard extends StatelessWidget {
  final MarketItem item;
  final VoidCallback onTap;

  const _MarketCard({
    required this.item,
    required this.onTap,
  });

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
  Widget build(BuildContext context) {
    final accent = _getAccent(item.symbol);

    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: onTap,
      child: Container(
        width: 225,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF121A2B),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.white10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              backgroundColor: accent.withOpacity(0.15),
              child: Icon(_getIcon(item.symbol), color: accent),
            ),
            const SizedBox(height: 12),
            Text(
              item.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              item.displayRate,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: accent,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            if (item.tertiaryRate.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                item.tertiaryRate,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white60,
                  fontSize: 15,
                ),
              ),
            ],
            Text(
              item.secondaryRate,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 13,
              ),
            ),
            // if (item.tertiaryRate.isNotEmpty) ...[
            //   const SizedBox(height: 4),
            //   Text(
            //     item.tertiaryRate,
            //     maxLines: 1,
            //     overflow: TextOverflow.ellipsis,
            //     style: const TextStyle(
            //       color: Colors.white60,
            //       fontSize: 13,
            //     ),
            //   ),
            // ],
            const SizedBox(height: 10),
            Text(
              item.country,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white54,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CompareTile extends StatelessWidget {
  final String title;
  final String subtitle;

  const _CompareTile({
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: Color(0xFF1A2438),
          child: Icon(Icons.compare_arrows),
        ),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
