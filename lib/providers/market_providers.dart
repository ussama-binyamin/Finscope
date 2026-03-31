// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import '../models/market_item.dart';
// import '../repositories/market_repository.dart';

// final marketRepositoryProvider = Provider<MarketRepository>((ref) {
//   return MarketRepository();
// });

// final marketOverviewProvider = FutureProvider<List<MarketItem>>((ref) async {
//   return ref.read(marketRepositoryProvider).fetchMarketOverview();
// });
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/market_item.dart';
import '../repositories/market_repository.dart';

final marketRepositoryProvider = Provider<MarketRepository>((ref) {
  return MarketRepository();
});

final marketOverviewProvider = FutureProvider<List<MarketItem>>((ref) async {
  return ref.read(marketRepositoryProvider).fetchMarketOverview();
});

final marketDetailProvider =
    FutureProvider.family<MarketItem, String>((ref, symbol) async {
  return ref.read(marketRepositoryProvider).fetchMarketDetail(symbol);
});
