import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/market_item.dart';

class MarketRepository {
  static const String baseUrl = 'https://cb.moversloader.com/Usama/api';

  Future<List<MarketItem>> fetchMarketOverview() async {
    final url = Uri.parse('$baseUrl/market_overview.php');
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Failed to load market overview');
    }

    final decoded = jsonDecode(response.body);

    if (decoded['success'] != true) {
      throw Exception(decoded['message'] ?? 'Unknown error');
    }

    final List data = decoded['data'] as List;
    return data.map((e) => MarketItem.fromJson(e)).toList();
  }

  Future<MarketItem> fetchMarketDetail(String symbol) async {
    final url = Uri.parse('$baseUrl/market_detail.php?symbol=$symbol');
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Failed to load market detail');
    }

    final decoded = jsonDecode(response.body);

    if (decoded['success'] != true) {
      throw Exception(decoded['message'] ?? 'Unknown error');
    }

    return MarketItem.fromJson(decoded['data']);
  }
}
