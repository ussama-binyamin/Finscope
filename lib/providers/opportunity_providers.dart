import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/opportunity.dart';
import '../repositories/opportunity_repository.dart';

final opportunityRepositoryProvider = Provider<OpportunityRepository>((ref) {
  return OpportunityRepository();
});

final opportunitiesProvider = FutureProvider<List<Opportunity>>((ref) async {
  return ref.read(opportunityRepositoryProvider).fetchOpportunities();
});

final opportunityDetailProvider = FutureProvider.family<Opportunity, int>((ref, id) async {
  return ref.read(opportunityRepositoryProvider).fetchOpportunityDetail(id);
});
