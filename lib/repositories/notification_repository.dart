import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/app_notification.dart';

class NotificationRepository {
  static const String baseUrl = 'https://cb.moversloader.com/Usama/api';

  Future<List<AppNotification>> fetchNotifications() async {
    final url = Uri.parse('$baseUrl/notifications.php');
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Failed to load notifications');
    }

    final decoded = jsonDecode(response.body);

    if (decoded['success'] != true) {
      throw Exception(decoded['message'] ?? 'Unknown error');
    }

    final List data = decoded['data'] as List;
    return data.map((e) => AppNotification.fromJson(e)).toList();
  }
}
