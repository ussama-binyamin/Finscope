// // This is a basic Flutter widget test.
// //
// // To perform an interaction with a widget in your test, use the WidgetTester
// // utility in the flutter_test package. For example, you can send tap and scroll
// // gestures. You can also use WidgetTester to find child widgets in the widget
// // tree, read text, and verify that the values of widget properties are correct.

// import 'package:flutter/material.dart';
// import 'package:flutter_test/flutter_test.dart';

// import 'package:finscope/main.dart';

// void main() {
//   testWidgets('Counter increments smoke test', (WidgetTester tester) async {
//     // Build our app and trigger a frame.
//     await tester.pumpWidget(const FinScopeApp());

//     // Verify that our counter starts at 0.
//     expect(find.text('0'), findsOneWidget);
//     expect(find.text('1'), findsNothing);

//     // Tap the '+' icon and trigger a frame.
//     await tester.tap(find.byIcon(Icons.add));
//     await tester.pump();

//     // Verify that our counter has incremented.
//     expect(find.text('0'), findsNothing);
//     expect(find.text('1'), findsOneWidget);
//   });
// }
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:finscope/main.dart';
import 'package:finscope/models/opportunity.dart';
import 'package:finscope/providers/opportunity_providers.dart';
import 'package:finscope/repositories/opportunity_repository.dart';

class FakeOpportunityRepository extends OpportunityRepository {
  @override
  Future<List<Opportunity>> fetchOpportunities() async {
    return [
      Opportunity(
        id: 1,
        title: 'Demo Trading',
        category: 'Trading',
        shortDescription: 'Practice trading with a demo account.',
        longDescription: 'Learn trading without risking real money.',
        riskLevel: 'High Risk',
        difficulty: 'Beginner',
        capitalRequired: 'No Capital',
        timeCommitment: '1-2 hours/day',
        earningModel: 'Trading profits',
        pros: 'Good for learning',
        cons: 'Can feel unrealistic vs live trading',
        steps: 'Sign up, open demo, practice, learn risk management',
        officialUrl: 'https://www.etoro.com/trading/demo-account/',
        colorTag: 'green',
      ),
    ];
  }

  @override
  Future<Opportunity> fetchOpportunityDetail(int id) async {
    return Opportunity(
      id: id,
      title: 'Demo Trading',
      category: 'Trading',
      shortDescription: 'Practice trading with a demo account.',
      longDescription: 'Learn trading without risking real money.',
      riskLevel: 'High Risk',
      difficulty: 'Beginner',
      capitalRequired: 'No Capital',
      timeCommitment: '1-2 hours/day',
      earningModel: 'Trading profits',
      pros: 'Good for learning',
      cons: 'Can feel unrealistic vs live trading',
      steps: 'Sign up, open demo, practice, learn risk management',
      officialUrl: 'https://www.etoro.com/trading/demo-account/',
      colorTag: 'green',
    );
  }
}

void main() {
  testWidgets('FinScope app builds', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          opportunityRepositoryProvider.overrideWithValue(
            FakeOpportunityRepository(),
          ),
        ],
        child: const FinScopeApp(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.byType(FinScopeApp), findsOneWidget);
  });
}
