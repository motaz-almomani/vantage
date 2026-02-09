import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class StockDetailsScreen extends StatelessWidget {
  final String symbol;
  final String price;
  final String change;
  final bool isPredictedUp;

  const StockDetailsScreen({
    super.key,
    required this.symbol,
    required this.price,
    required this.change,
    required this.isPredictedUp,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('$symbol Analysis'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              color: AppTheme.darkBrown,
              width: double.infinity,
              child: Column(
                children: [
                  Text(
                    symbol,
                    style: const TextStyle(color: AppTheme.lightGold, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    price,
                    style: const TextStyle(color: Colors.white, fontSize: 48, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    change,
                    style: TextStyle(
                      color: change.contains('+') ? Colors.greenAccent : Colors.redAccent,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle('AI Prediction Insight'),
                  const SizedBox(height: 12),
                  _buildPredictionCard(),
                  const SizedBox(height: 24),
                  _buildSectionTitle('Technical Indicators'),
                  const SizedBox(height: 12),
                  _buildIndicatorRow('RSI', '65.2 (Neutral)'),
                  _buildIndicatorRow('MACD', 'Bullish Crossover'),
                  _buildIndicatorRow('Moving Avg', 'Strong Buy'),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20),
        child: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.gold,
            minimumSize: const Size(double.infinity, 55),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          ),
          child: const Text('Execute Trade', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.darkBrown),
    );
  }

  Widget _buildPredictionCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isPredictedUp ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: isPredictedUp ? Colors.green : Colors.red, width: 1),
      ),
      child: Row(
        children: [
          Icon(isPredictedUp ? Icons.auto_graph : Icons.trending_down, color: isPredictedUp ? Colors.green : Colors.red, size: 40),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isPredictedUp ? 'Bullish Trend Expected' : 'Bearish Trend Expected',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: isPredictedUp ? Colors.green : Colors.red),
                ),
                Text(
                  isPredictedUp
                    ? 'Our AI expects price to rise by 3-5% in the next session.'
                    : 'Our AI expects a short-term correction of 2-4%.',
                  style: const TextStyle(fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIndicatorRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
          Text(value, style: const TextStyle(color: AppTheme.gold, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
