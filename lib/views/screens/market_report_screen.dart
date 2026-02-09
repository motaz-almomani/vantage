import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/localization/app_translations.dart';

class MarketReportScreen extends StatelessWidget {
  const MarketReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppTranslations.translate(context, 'detailed_report')),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppTranslations.translate(context, 'market_summary'),
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppTheme.darkBrown),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.gold.withOpacity(0.1),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: AppTheme.gold),
              ),
              child: Text(
                AppTranslations.translate(context, 'analysis_desc'),
                style: const TextStyle(fontSize: 15, height: 1.5),
              ),
            ),
            const SizedBox(height: 24),
            _buildReportSection(
              context,
              titleKey: 'trend_analysis',
              contentKey: 'trend_content',
              icon: Icons.trending_up,
              iconColor: Colors.green,
            ),
            const SizedBox(height: 16),
            _buildReportSection(
              context,
              titleKey: 'volatility_alert',
              contentKey: 'volatility_content',
              icon: Icons.warning_amber_rounded,
              iconColor: Colors.orange,
            ),
            const SizedBox(height: 16),
            _buildReportSection(
              context,
              titleKey: 'recommended_action',
              contentKey: 'action_content',
              icon: Icons.lightbulb_outline,
              iconColor: AppTheme.gold,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReportSection(BuildContext context, {required String titleKey, required String contentKey, required IconData icon, required Color iconColor}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: iconColor),
            const SizedBox(width: 8),
            Text(
              AppTranslations.translate(context, titleKey),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          AppTranslations.translate(context, contentKey),
          style: const TextStyle(color: Colors.grey, fontSize: 14, height: 1.4),
        ),
      ],
    );
  }
}
