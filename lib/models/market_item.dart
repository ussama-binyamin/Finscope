// // class MarketItem {
// //   final String symbol;
// //   final String title;
// //   final String displayRate;
// //   final String secondaryRate;
// //   final String country;
// //   final String lastUpdated;
// //   final String sourceName;
// //   final String sourceUrl;

// //   MarketItem({
// //     required this.symbol,
// //     required this.title,
// //     required this.displayRate,
// //     required this.secondaryRate,
// //     required this.country,
// //     required this.lastUpdated,
// //     required this.sourceName,
// //     required this.sourceUrl,
// //   });

// //   factory MarketItem.fromJson(Map<String, dynamic> json) {
// //     return MarketItem(
// //       symbol: json['symbol'] ?? '',
// //       title: json['title'] ?? '',
// //       displayRate: json['display_rate'] ?? '',
// //       secondaryRate: json['secondary_rate'] ?? '',
// //       country: json['country'] ?? '',
// //       lastUpdated: json['last_updated'] ?? '',
// //       sourceName: json['source_name'] ?? '',
// //       sourceUrl: json['source_url'] ?? '',
// //     );
// //   }
// // }
// class MarketItem {
//   final String symbol;
//   final String title;
//   final String displayRate;
//   final String secondaryRate;
//   final String country;
//   final String lastUpdated;
//   final String sourceName;
//   final String sourceUrl;
//   final String description;

//   MarketItem({
//     required this.symbol,
//     required this.title,
//     required this.displayRate,
//     required this.secondaryRate,
//     required this.country,
//     required this.lastUpdated,
//     required this.sourceName,
//     required this.sourceUrl,
//     required this.description,
//   });

//   factory MarketItem.fromJson(Map<String, dynamic> json) {
//     return MarketItem(
//       symbol: json['symbol'] ?? '',
//       title: json['title'] ?? '',
//       displayRate: json['display_rate'] ?? '',
//       secondaryRate: json['secondary_rate'] ?? '',
//       country: json['country'] ?? '',
//       lastUpdated: json['last_updated'] ?? '',
//       sourceName: json['source_name'] ?? '',
//       sourceUrl: json['source_url'] ?? '',
//       description: json['description'] ?? '',
//     );
//   }
// }
class MarketItem {
  final String symbol;
  final String title;
  final String displayRate;
  final String secondaryRate;
  final String country;
  final String lastUpdated;
  final String sourceName;
  final String sourceUrl;
  final String description;
  final String tertiaryRate;

  MarketItem({
    required this.symbol,
    required this.title,
    required this.displayRate,
    required this.secondaryRate,
    required this.country,
    required this.lastUpdated,
    required this.sourceName,
    required this.sourceUrl,
    required this.description,
    required this.tertiaryRate,
  });

  factory MarketItem.fromJson(Map<String, dynamic> json) {
    return MarketItem(
      symbol: json['symbol'] ?? '',
      title: json['title'] ?? '',
      displayRate: json['display_rate'] ?? '',
      secondaryRate: json['secondary_rate'] ?? '',
      country: json['country'] ?? '',
      lastUpdated: json['last_updated'] ?? '',
      sourceName: json['source_name'] ?? '',
      sourceUrl: json['source_url'] ?? '',
      description: json['description'] ?? '',
      tertiaryRate: json['tertiary_rate'] ?? '',
    );
  }
}
