import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../models/app_notification.dart';
import '../providers/notification_providers.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  IconData _iconForType(String type) {
    switch (type.toLowerCase()) {
      case 'market':
        return Icons.trending_up;
      case 'learn':
        return Icons.school_outlined;
      case 'opportunity':
        return Icons.work_outline;
      default:
        return Icons.notifications_none;
    }
  }

  void _handleTap(BuildContext context, AppNotification item) {
    switch (item.type.toLowerCase()) {
      case 'market':
        context.push('/market/${item.targetValue}');
        break;
      case 'opportunity':
        context.push('/detail/${item.targetValue}');
        break;
      case 'learn':
        if (item.targetValue == 'trading-basics') {
          context.push(
            '/learn-detail',
            extra: {
              'title': 'Trading basics',
              'subtitle':
                  'Learn the difference between day trading, swing trading, and demo accounts.',
              'description':
                  'Trading involves buying and selling assets to earn from price movement. Day trading usually happens within the same day, while swing trading holds positions for days or weeks. Demo accounts help beginners practice without risking real money. Before live trading, users should understand risk management, emotional control, and market volatility.',
              'sourceName': 'eToro',
              'sourceUrl': 'https://www.etoro.com/trading/',
            },
          );
        }
        break;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notificationsAsync = ref.watch(notificationsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        centerTitle: true,
      ),
      body: RefreshIndicator(
        onRefresh: () async => ref.refresh(notificationsProvider.future),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Recent Updates',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            notificationsAsync.when(
              data: (items) {
                if (items.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.only(top: 30),
                    child: Center(
                      child: Text('No notifications available.'),
                    ),
                  );
                }

                return Column(
                  children: items.map((item) {
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        onTap: () => _handleTap(context, item),
                        leading: CircleAvatar(
                          child: Icon(_iconForType(item.type)),
                        ),
                        title: Text(item.title),
                        subtitle: Text(item.subtitle),
                        trailing: Text(
                          item.createdAt,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.white54,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                );
              },
              loading: () => const Padding(
                padding: EdgeInsets.all(20),
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (e, _) => Padding(
                padding: const EdgeInsets.all(20),
                child: Center(child: Text('Error: $e')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
