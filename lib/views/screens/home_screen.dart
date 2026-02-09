import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/localization/app_translations.dart';
import 'stock_details_screen.dart';
import 'settings_screen.dart';
import 'predictions_screen.dart';
import 'market_report_screen.dart'; // Import the new screen

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> _screens = [
      const HomeContent(),
      const PredictionsScreen(),
      const SettingsScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(AppTranslations.translate(context, 'app_title')),
        actions: [
          IconButton(icon: const Icon(Icons.account_circle), onPressed: () {}),
        ],
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: AppTheme.gold,
        unselectedItemColor: AppTheme.darkBrown.withOpacity(0.5),
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.dashboard),
            label: AppTranslations.translate(context, 'home'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.analytics),
            label: AppTranslations.translate(context, 'predictions'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.settings),
            label: AppTranslations.translate(context, 'settings'),
          ),
        ],
      ),
    );
  }
}

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAIPredictionBanner(context),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              AppTranslations.translate(context, 'top_predictions'),
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppTheme.darkBrown,
              ),
            ),
          ),
          _buildStockList(context),
        ],
      ),
    );
  }

  Widget _buildAIPredictionBanner(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.darkBrown, AppTheme.gold],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppTheme.gold.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppTranslations.translate(context, 'market_outlook'),
            style: const TextStyle(color: AppTheme.lightGold, fontSize: 16),
          ),
          const SizedBox(height: 8),
          Text(
            AppTranslations.translate(context, 'bullish_msg'),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const MarketReportScreen()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.brightOrange,
              foregroundColor: Colors.white,
            ),
            child: Text(AppTranslations.translate(context, 'view_report')),
          ),
        ],
      ),
    );
  }

  Widget _buildStockList(BuildContext context) {
    final List<Map<String, dynamic>> stocks = [
      {'symbol': 'AAPL', 'name': 'Apple Inc.', 'trend': 'UP', 'confidence': '92%'},
      {'symbol': 'TSLA', 'name': 'Tesla Motors', 'trend': 'DOWN', 'confidence': '85%'},
      {'symbol': 'NVDA', 'name': 'NVIDIA Corp.', 'trend': 'UP', 'confidence': '88%'},
      {'symbol': 'MSFT', 'name': 'Microsoft', 'trend': 'UP', 'confidence': '90%'},
    ];

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: stocks.length,
      itemBuilder: (context, index) {
        final stock = stocks[index];
        final bool isUp = stock['trend'] == 'UP';

        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => StockDetailsScreen(
                  symbol: stock['symbol'],
                  price: isUp ? '\$185.92' : '\$162.10',
                  change: isUp ? '+2.4%' : '-1.8%',
                  isPredictedUp: isUp,
                ),
              ),
            );
          },
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: AppTheme.lightGold.withOpacity(0.5)),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppTheme.lightGold.withOpacity(0.2),
                  child: Text(
                    stock['symbol'][0],
                    style: const TextStyle(color: AppTheme.darkBrown, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        stock['symbol'],
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      Text(stock['name'], style: TextStyle(color: Colors.grey[600])),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      children: [
                        Icon(
                          isUp ? Icons.trending_up : Icons.trending_down,
                          color: isUp ? Colors.green : Colors.red,
                          size: 20,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          stock['confidence'],
                          style: TextStyle(
                            color: isUp ? Colors.green : Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const Text('AI Confidence', style: TextStyle(fontSize: 10, color: Colors.grey)),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
