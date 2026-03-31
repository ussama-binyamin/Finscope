// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';

// class ProfileScreen extends StatelessWidget {
//   const ProfileScreen({super.key});

//   void _openDetail(
//     BuildContext context, {
//     required String title,
//     required String description,
//     required IconData icon,
//   }) {
//     context.push(
//       '/profile-detail',
//       extra: {
//         'title': title,
//         'description': description,
//         'icon': icon,
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: ListView(
//         padding: const EdgeInsets.all(20),
//         children: [
//           const _ProfileHeader(),
//           const SizedBox(height: 24),
//           const Text(
//             'Account & App Info',
//             style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 12),
//           _ProfileInfoCard(
//             icon: Icons.person_outline,
//             title: 'Guest User',
//             subtitle: 'You are currently exploring FinScope in discovery mode.',
//             onTap: () => _openDetail(
//               context,
//               title: 'Guest User',
//               description:
//                   'You are currently using FinScope as a guest user. In future versions, you can add account login, saved items, custom watchlists, alerts, and personalized finance recommendations.',
//               icon: Icons.person_outline,
//             ),
//           ),
//           _ProfileInfoCard(
//             icon: Icons.verified_outlined,
//             title: 'App Purpose',
//             subtitle:
//                 'FinScope helps users explore trading, investing, Etsy, dropshipping, market prices, and learning resources in one place.',
//             onTap: () => _openDetail(
//               context,
//               title: 'App Purpose',
//               description:
//                   'FinScope is designed as a finance discovery and learning platform. It helps users explore different earning, investing, and market-tracking paths such as trading, Etsy, dropshipping, currencies, gold, silver, and beginner learning resources from one app experience.',
//               icon: Icons.verified_outlined,
//             ),
//           ),
//           const SizedBox(height: 24),
//           const Text(
//             'Important Information',
//             style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 12),
//           _ProfileInfoCard(
//             icon: Icons.info_outline,
//             title: 'Disclaimer',
//             subtitle:
//                 'This app is for educational and discovery purposes only. It does not provide financial advice.',
//             onTap: () => _openDetail(
//               context,
//               title: 'Disclaimer',
//               description:
//                   'FinScope is for educational and discovery purposes only. It does not provide financial, investment, or legal advice. Users should always review official platform terms, risks, fees, and source information before making any financial decision.',
//               icon: Icons.info_outline,
//             ),
//           ),
//           _ProfileInfoCard(
//             icon: Icons.security_outlined,
//             title: 'Privacy & Security',
//             subtitle:
//                 'Sensitive financial actions should always be completed through secure official platforms.',
//             onTap: () => _openDetail(
//               context,
//               title: 'Privacy & Security',
//               description:
//                   'Sensitive account actions, money transfers, and real transactions should always be completed through secure official platforms. FinScope can be connected to your own backend and hosted APIs, but production-grade apps should also use authentication, encryption, protected endpoints, and secure infrastructure.',
//               icon: Icons.security_outlined,
//             ),
//           ),
//           _ProfileInfoCard(
//             icon: Icons.public,
//             title: 'Official Sources',
//             subtitle:
//                 'Market prices and rates should always be verified through official or trusted linked sources.',
//             onTap: () => _openDetail(
//               context,
//               title: 'Official Sources',
//               description:
//                   'FinScope includes official or trusted source links for learning and market discovery. Currency rates, precious metals, and platform details should always be checked against the official source websites linked inside the app before relying on the information.',
//               icon: Icons.public,
//             ),
//           ),
//           const SizedBox(height: 24),
//           const Text(
//             'Application',
//             style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 12),
//           _ProfileInfoCard(
//             icon: Icons.apps_outlined,
//             title: 'Version',
//             subtitle: 'FinScope v1.0.0',
//             onTap: () => _openDetail(
//               context,
//               title: 'Version',
//               description:
//                   'You are currently using FinScope version 1.0.0. This version includes opportunities, live market snapshot, market detail pages, learning cards, notifications, search, and profile information modules.',
//               icon: Icons.apps_outlined,
//             ),
//           ),
//           _ProfileInfoCard(
//             icon: Icons.support_agent_outlined,
//             title: 'Support',
//             subtitle:
//                 'This section can later be used for help, feedback, reporting issues, or support contact.',
//             onTap: () => _openDetail(
//               context,
//               title: 'Support',
//               description:
//                   'This support section can later be expanded with contact support, issue reporting, FAQ, email support, WhatsApp support, or an in-app help center. Right now it serves as a placeholder for your future support workflow.',
//               icon: Icons.support_agent_outlined,
//             ),
//           ),
//           _ProfileInfoCard(
//             icon: Icons.lightbulb_outline,
//             title: 'Future Features',
//             subtitle:
//                 'Saved watchlists, login, finance suggestions, alerts, and advanced tools can be added later.',
//             onTap: () => _openDetail(
//               context,
//               title: 'Future Features',
//               description:
//                   'Future versions of FinScope can include login/signup, saved market watchlists, personalized alerts, push notifications, AI-based suggestions, premium learning modules, advanced search filters, and user-specific finance dashboards.',
//               icon: Icons.lightbulb_outline,
//             ),
//           ),
//           const SizedBox(height: 20),
//         ],
//       ),
//     );
//   }
// }

// class _ProfileHeader extends StatelessWidget {
//   const _ProfileHeader();

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(22),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(28),
//         gradient: const LinearGradient(
//           colors: [Color(0xFF00E676), Color(0xFF3B82F6)],
//         ),
//       ),
//       child: const Row(
//         children: [
//           CircleAvatar(
//             radius: 32,
//             backgroundColor: Colors.black12,
//             child: Icon(
//               Icons.account_circle_outlined,
//               size: 40,
//               color: Colors.black,
//             ),
//           ),
//           SizedBox(width: 16),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   'Profile',
//                   style: TextStyle(
//                     fontSize: 28,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black,
//                   ),
//                 ),
//                 SizedBox(height: 6),
//                 Text(
//                   'Manage your app information, privacy notes, disclaimers, and future account settings.',
//                   style: TextStyle(
//                     color: Colors.black87,
//                     height: 1.4,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _ProfileInfoCard extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final String subtitle;
//   final VoidCallback onTap;

//   const _ProfileInfoCard({
//     required this.icon,
//     required this.title,
//     required this.subtitle,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       margin: const EdgeInsets.only(bottom: 12),
//       child: ListTile(
//         onTap: onTap,
//         leading: CircleAvatar(
//           backgroundColor: const Color(0xFF121A2B),
//           child: Icon(icon),
//         ),
//         title: Text(title),
//         subtitle: Padding(
//           padding: const EdgeInsets.only(top: 4),
//           child: Text(
//             subtitle,
//             style: const TextStyle(height: 1.4),
//           ),
//         ),
//         trailing: const Icon(Icons.chevron_right),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/auth_providers.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  void _openDetail(
    BuildContext context, {
    required String title,
    required String description,
    required IconData icon,
  }) {
    context.push(
      '/profile-detail',
      extra: {
        'title': title,
        'description': description,
        'icon': icon,
      },
    );
  }

  Future<void> _confirmLogout(BuildContext context, WidgetRef ref) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('No'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Yes'),
          ),
        ],
      ),
    );

    if (result == true) {
      await ref.read(authRepositoryProvider).logout();
      ref.read(authStateProvider.notifier).state = null;

      if (context.mounted) {
        context.go('/login');
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const _ProfileHeader(),
          const SizedBox(height: 24),
          const Text(
            'Account & App Info',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          _ProfileInfoCard(
            icon: Icons.person_outline,
            title: 'Guest User',
            subtitle: 'You are currently exploring FinScope in discovery mode.',
            onTap: () => _openDetail(
              context,
              title: 'Guest User',
              description:
                  'You are currently using FinScope as a guest user. In future versions, you can add account login, saved items, custom watchlists, alerts, and personalized finance recommendations.',
              icon: Icons.person_outline,
            ),
          ),
          _ProfileInfoCard(
            icon: Icons.verified_outlined,
            title: 'App Purpose',
            subtitle:
                'FinScope helps users explore trading, investing, Etsy, dropshipping, market prices, and learning resources in one place.',
            onTap: () => _openDetail(
              context,
              title: 'App Purpose',
              description:
                  'FinScope is designed as a finance discovery and learning platform. It helps users explore different earning, investing, and market-tracking paths such as trading, Etsy, dropshipping, currencies, gold, silver, and beginner learning resources from one app experience.',
              icon: Icons.verified_outlined,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Important Information',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          _ProfileInfoCard(
            icon: Icons.info_outline,
            title: 'Disclaimer',
            subtitle:
                'This app is for educational and discovery purposes only. It does not provide financial advice.',
            onTap: () => _openDetail(
              context,
              title: 'Disclaimer',
              description:
                  'FinScope is for educational and discovery purposes only. It does not provide financial, investment, or legal advice. Users should always review official platform terms, risks, fees, and source information before making any financial decision.',
              icon: Icons.info_outline,
            ),
          ),
          _ProfileInfoCard(
            icon: Icons.security_outlined,
            title: 'Privacy & Security',
            subtitle:
                'Sensitive financial actions should always be completed through secure official platforms.',
            onTap: () => _openDetail(
              context,
              title: 'Privacy & Security',
              description:
                  'Sensitive account actions, money transfers, and real transactions should always be completed through secure official platforms. FinScope can be connected to your own backend and hosted APIs, but production-grade apps should also use authentication, encryption, protected endpoints, and secure infrastructure.',
              icon: Icons.security_outlined,
            ),
          ),
          _ProfileInfoCard(
            icon: Icons.public,
            title: 'Official Sources',
            subtitle:
                'Market prices and rates should always be verified through official or trusted linked sources.',
            onTap: () => _openDetail(
              context,
              title: 'Official Sources',
              description:
                  'FinScope includes official or trusted source links for learning and market discovery. Currency rates, precious metals, and platform details should always be checked against the official source websites linked inside the app before relying on the information.',
              icon: Icons.public,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Application',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          _ProfileInfoCard(
            icon: Icons.apps_outlined,
            title: 'Version',
            subtitle: 'FinScope v1.0.0',
            onTap: () => _openDetail(
              context,
              title: 'Version',
              description:
                  'You are currently using FinScope version 1.0.0. This version includes opportunities, live market snapshot, market detail pages, learning cards, notifications, search, and profile information modules.',
              icon: Icons.apps_outlined,
            ),
          ),
          _ProfileInfoCard(
            icon: Icons.support_agent_outlined,
            title: 'Support',
            subtitle:
                'This section can later be used for help, feedback, reporting issues, or support contact.',
            onTap: () => _openDetail(
              context,
              title: 'Support',
              description:
                  'This support section can later be expanded with contact support, issue reporting, FAQ, email support, WhatsApp support, or an in-app help center. Right now it serves as a placeholder for your future support workflow.',
              icon: Icons.support_agent_outlined,
            ),
          ),
          _ProfileInfoCard(
            icon: Icons.lightbulb_outline,
            title: 'Future Features',
            subtitle:
                'Saved watchlists, login, finance suggestions, alerts, and advanced tools can be added later.',
            onTap: () => _openDetail(
              context,
              title: 'Future Features',
              description:
                  'Future versions of FinScope can include login/signup, saved market watchlists, personalized alerts, push notifications, AI-based suggestions, premium learning modules, advanced search filters, and user-specific finance dashboards.',
              icon: Icons.lightbulb_outline,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Session',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              onTap: () => _confirmLogout(context, ref),
              leading: const CircleAvatar(
                backgroundColor: Color(0xFF121A2B),
                child: Icon(Icons.logout),
              ),
              title: const Text('Logout'),
              subtitle: const Text('Sign out from your FinScope account'),
              trailing: const Icon(Icons.chevron_right),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [Color(0xFF00E676), Color(0xFF3B82F6)],
        ),
      ),
      child: const Row(
        children: [
          CircleAvatar(
            radius: 32,
            backgroundColor: Colors.black12,
            child: Icon(
              Icons.account_circle_outlined,
              size: 40,
              color: Colors.black,
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Profile',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Manage your app information, privacy notes, disclaimers, and future account settings.',
                  style: TextStyle(
                    color: Colors.black87,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileInfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _ProfileInfoCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: const Color(0xFF121A2B),
          child: Icon(icon),
        ),
        title: Text(title),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            subtitle,
            style: const TextStyle(height: 1.4),
          ),
        ),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
