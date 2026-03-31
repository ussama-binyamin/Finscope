import 'package:flutter/material.dart';

import '../models/opportunity.dart';

class OpportunityCard extends StatelessWidget {
  final Opportunity opportunity;
  final VoidCallback onTap;
  const OpportunityCard({super.key, required this.opportunity, required this.onTap});

  Color _riskColor(String risk) {
    final value = risk.toLowerCase();
    if (value.contains('low')) return const Color(0xFF00E676);
    if (value.contains('medium')) return const Color(0xFFF5C542);
    return const Color(0xFFFF5C5C);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(opportunity.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: _riskColor(opportunity.riskLevel).withOpacity(0.15),
                      borderRadius: BorderRadius.circular(99),
                    ),
                    child: Text(opportunity.riskLevel, style: TextStyle(color: _riskColor(opportunity.riskLevel))),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(opportunity.shortDescription, style: const TextStyle(color: Colors.white70)),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _MiniBadge(text: opportunity.category),
                  _MiniBadge(text: opportunity.difficulty),
                  _MiniBadge(text: opportunity.capitalRequired),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MiniBadge extends StatelessWidget {
  final String text;
  const _MiniBadge({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFF111B2E),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(text, style: const TextStyle(fontSize: 12)),
    );
  }
}
