class AppNotification {
  final int id;
  final String title;
  final String subtitle;
  final String type;
  final String targetValue;
  final String createdAt;

  AppNotification({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.type,
    required this.targetValue,
    required this.createdAt,
  });

  factory AppNotification.fromJson(Map<String, dynamic> json) {
    return AppNotification(
      id: int.tryParse(json['id'].toString()) ?? 0,
      title: json['title'] ?? '',
      subtitle: json['subtitle'] ?? '',
      type: json['type'] ?? '',
      targetValue: json['target_value'] ?? '',
      createdAt: json['created_at'] ?? '',
    );
  }
}
