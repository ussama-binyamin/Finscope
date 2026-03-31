class Opportunity {
  final int id;
  final String title;
  final String category;
  final String shortDescription;
  final String longDescription;
  final String riskLevel;
  final String difficulty;
  final String capitalRequired;
  final String timeCommitment;
  final String earningModel;
  final String pros;
  final String cons;
  final String steps;
  final String officialUrl;
  final String colorTag;

  Opportunity({
    required this.id,
    required this.title,
    required this.category,
    required this.shortDescription,
    required this.longDescription,
    required this.riskLevel,
    required this.difficulty,
    required this.capitalRequired,
    required this.timeCommitment,
    required this.earningModel,
    required this.pros,
    required this.cons,
    required this.steps,
    required this.officialUrl,
    required this.colorTag,
  });

  factory Opportunity.fromJson(Map<String, dynamic> json) => Opportunity(
        id: int.parse(json['id'].toString()),
        title: json['title'] ?? '',
        category: json['category'] ?? '',
        shortDescription: json['short_description'] ?? '',
        longDescription: json['long_description'] ?? '',
        riskLevel: json['risk_level'] ?? '',
        difficulty: json['difficulty'] ?? '',
        capitalRequired: json['capital_required'] ?? '',
        timeCommitment: json['time_commitment'] ?? '',
        earningModel: json['earning_model'] ?? '',
        pros: json['pros'] ?? '',
        cons: json['cons'] ?? '',
        steps: json['steps'] ?? '',
        officialUrl: json['official_url'] ?? '',
        colorTag: json['color_tag'] ?? 'green',
      );
}
