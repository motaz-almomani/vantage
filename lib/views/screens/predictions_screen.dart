import 'dart:io';
import 'package:flutter/material.dart';
import '../../core/localization/app_translations.dart';
import '../../core/theme/app_theme.dart';
import '../../core/services/gemini_service.dart';

class PredictionsScreen extends StatefulWidget {
  const PredictionsScreen({super.key});

  @override
  State<PredictionsScreen> createState() => _PredictionsScreenState();
}

class _PredictionsScreenState extends State<PredictionsScreen> {
  bool _isConnected = false;
  bool _isLoading = true;
  List<Map<String, dynamic>> _predictions = [];
  final GeminiService _geminiService = GeminiService();
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData({String? query}) async {
    setState(() {
      _isLoading = true;
    });

    try {
      final result = await InternetAddress.lookup('google.com');
      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
        final geminiData = await _geminiService.getStockPredictions(query: query);
        setState(() {
          _predictions = geminiData;
          _isConnected = true;
          _isLoading = false;
        });
      }
    } on SocketException catch (_) {
      setState(() {
        _isConnected = false;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildSearchBar(),
        Expanded(
          child: _buildBody(),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'Search stock/crypto (e.g. NVDA)',
          prefixIcon: const Icon(Icons.search, color: AppTheme.gold),
          suffixIcon: IconButton(
            icon: const Icon(Icons.send, color: AppTheme.gold),
            onPressed: () {
              if (_searchController.text.isNotEmpty) {
                _fetchData(query: _searchController.text);
              }
            },
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: AppTheme.gold),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: AppTheme.gold, width: 2),
          ),
        ),
        onSubmitted: (value) {
          if (value.isNotEmpty) {
            _fetchData(query: value);
          }
        },
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (!_isConnected) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.wifi_off, size: 64, color: Colors.grey),
            const SizedBox(height: 16),
            Text(AppTranslations.translate(context, 'no_internet')),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => _fetchData(),
              child: Text(AppTranslations.translate(context, 'retry')),
            ),
          ],
        ),
      );
    }

    if (_predictions.isEmpty) {
      return const Center(child: Text('No results found. Try searching for a specific stock.'));
    }

    return RefreshIndicator(
      onRefresh: () => _fetchData(),
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _predictions.length,
        itemBuilder: (context, index) {
          final item = _predictions[index];
          final String symbol = item['symbol'] ?? '???';
          final String trend = item['trend'] ?? 'NEUTRAL';
          final String confidence = item['confidence'] ?? '0%';
          final String price = item['price'] ?? 'N/A';

          Color trendColor = Colors.orange;
          if (trend == 'UP') trendColor = Colors.green;
          if (trend == 'DOWN') trendColor = Colors.red;

          return _buildPredictionCard(symbol, trend, confidence, price, trendColor);
        },
      ),
    );
  }

  Widget _buildPredictionCard(String symbol, String trend, String confidence, String price, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.1),
          child: Text(symbol[0], style: TextStyle(color: color, fontWeight: FontWeight.bold)),
        ),
        title: Text(symbol, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Price: $price'),
            Text('Trend: $trend', style: TextStyle(color: color, fontWeight: FontWeight.bold)),
          ],
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(confidence, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 16)),
            const Text('AI Confidence', style: TextStyle(fontSize: 10)),
          ],
        ),
      ),
    );
  }
}
