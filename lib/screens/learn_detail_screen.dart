import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class LearnDetailScreen extends StatelessWidget {
  final String title;
  final String subtitle;
  final String description;
  final String sourceName;
  final String sourceUrl;

  const LearnDetailScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.sourceName,
    required this.sourceUrl,
  });

  Future<void> _openSource(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  IconData _getIcon(String title) {
    final lower = title.toLowerCase();

    if (lower.contains('trading')) return Icons.candlestick_chart;
    if (lower.contains('etsy')) return Icons.storefront_outlined;
    if (lower.contains('dropshipping')) return Icons.local_shipping_outlined;
    if (lower.contains('investing')) return Icons.trending_up;
    if (lower.contains('finance path')) return Icons.route_outlined;

    return Icons.school_outlined;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lesson Detail'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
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
                    backgroundColor: Colors.white10,
                    child: Icon(_getIcon(title), size: 28),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Lesson Overview',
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
                description,
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.6,
                  color: Colors.white70,
                ),
              ),
            ),
            const SizedBox(height: 22),
            const Text(
              'Source',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Card(
              child: ListTile(
                leading: const CircleAvatar(
                  child: Icon(Icons.public),
                ),
                title: Text(sourceName),
                subtitle: Text(sourceUrl),
              ),
            ),
            const SizedBox(height: 22),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _openSource(sourceUrl),
                icon: const Icon(Icons.open_in_new),
                label: const Text('Open Official Website'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
