// import 'package:flutter/material.dart';

// class LearnScreen extends StatelessWidget {
//   const LearnScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     const lessons = [
//       ['How to choose the right finance path', 'Match risk, time, and capital before starting.'],
//       ['Trading basics', 'Learn the difference between day trading, swing trading, and demo accounts.'],
//       ['Etsy digital products', 'Sell printables, templates, planners, and art without holding stock.'],
//       ['Dropshipping basics', 'Build a store, connect suppliers, and focus on product research and marketing.'],
//       ['Long-term investing', 'Use goals, diversification, and patience to build wealth over time.'],
//     ];

//     return SafeArea(
//       child: ListView(
//         padding: const EdgeInsets.all(20),
//         children: [
//           const Text('Learn', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
//           const SizedBox(height: 8),
//           const Text('Quick learning cards for beginners.'),
//           const SizedBox(height: 18),
//           ...lessons.map((lesson) => Card(
//                 margin: const EdgeInsets.only(bottom: 12),
//                 child: ListTile(
//                   leading: const CircleAvatar(child: Icon(Icons.school_outlined)),
//                   title: Text(lesson[0]),
//                   subtitle: Text(lesson[1]),
//                 ),
//               )),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lessons = [
      {
        'title': 'How to choose the right finance path',
        'subtitle': 'Match risk, time, and capital before starting.',
        'description':
            'Before starting any finance journey, first understand your available time, your risk tolerance, and how much capital you can invest. Someone with low capital and a creative mindset may prefer Etsy or digital products, while someone focused on long-term wealth building may prefer investing. The best path is the one that matches your goals, skill level, patience, and financial situation.',
        'sourceName': 'Investor.gov',
        'sourceUrl': 'https://www.investor.gov/',
      },
      {
        'title': 'Trading basics',
        'subtitle':
            'Learn the difference between day trading, swing trading, and demo accounts.',
        'description':
            'Trading involves buying and selling assets to earn from price movement. Day trading usually happens within the same day, while swing trading holds positions for days or weeks. Demo accounts help beginners practice without risking real money. Before live trading, users should understand risk management, emotional control, and market volatility.',
        'sourceName': 'eToro',
        'sourceUrl': 'https://www.etoro.com/trading/',
      },
      {
        'title': 'Etsy digital products',
        'subtitle':
            'Sell printables, templates, planners, and art without holding stock.',
        'description':
            'Etsy digital products are items customers can download after purchase, such as planners, templates, wall art, checklists, and printable files. This model is popular because there is no physical inventory, and one design can be sold many times. Success usually depends on product quality, keyword optimization, and attractive listing images.',
        'sourceName': 'Etsy Seller',
        'sourceUrl': 'https://www.etsy.com/sell',
      },
      {
        'title': 'Dropshipping basics',
        'subtitle':
            'Build a store, connect suppliers, and focus on product research and marketing.',
        'description':
            'Dropshipping is an e-commerce model where you sell products without keeping inventory yourself. When a customer places an order, a supplier fulfills it for you. This means your focus is on store setup, product research, branding, customer experience, and marketing. It is easier to start than traditional retail, but competition and advertising quality matter a lot.',
        'sourceName': 'Shopify',
        'sourceUrl': 'https://www.shopify.com/blog/dropshipping-guide',
      },
      {
        'title': 'Long-term investing',
        'subtitle':
            'Use goals, diversification, and patience to build wealth over time.',
        'description':
            'Long-term investing focuses on steady growth over years instead of quick short-term profits. Investors often use diversified portfolios, ETFs, stocks, or mutual funds to reduce risk. The key ideas are consistency, patience, goal setting, and not reacting emotionally to every market move. Long-term strategies are often better suited for wealth building than frequent speculative trading.',
        'sourceName': 'Robinhood Learn',
        'sourceUrl': 'https://robinhood.com/us/en/learn/',
      },
    ];

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Learn',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text('Quick learning cards for beginners.'),
          const SizedBox(height: 18),
          ...lessons.map(
            (lesson) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                onTap: () {
                  context.push(
                    '/learn-detail',
                    extra: {
                      'title': lesson['title'],
                      'subtitle': lesson['subtitle'],
                      'description': lesson['description'],
                      'sourceName': lesson['sourceName'],
                      'sourceUrl': lesson['sourceUrl'],
                    },
                  );
                },
                leading: const CircleAvatar(
                  child: Icon(Icons.school_outlined),
                ),
                title: Text(lesson['title']!),
                subtitle: Text(lesson['subtitle']!),
                trailing: const Icon(Icons.chevron_right),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
