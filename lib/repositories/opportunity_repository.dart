import 'dart:convert';

import 'package:http/http.dart' as http;

import '../core/api_config.dart';
import '../models/opportunity.dart';

class OpportunityRepository {
  Future<List<Opportunity>> fetchOpportunities() async {
    final response = await http.get(Uri.parse('${ApiConfig.baseUrl}/opportunities.php'));
    if (response.statusCode != 200) {
      throw Exception('Failed to load opportunities');
    }
    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final data = decoded['data'] as List<dynamic>;
    return data.map((e) => Opportunity.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<Opportunity> fetchOpportunityDetail(int id) async {
    final response = await http.get(Uri.parse('${ApiConfig.baseUrl}/opportunity_detail.php?id=$id'));
    if (response.statusCode != 200) {
      throw Exception('Failed to load opportunity');
    }
    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    return Opportunity.fromJson(decoded['data'] as Map<String, dynamic>);
  }
}
