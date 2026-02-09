import 'package:flutter/material.dart';
import 'stock_details_screen.dart';

class MarketScreen extends StatelessWidget {
  const MarketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: const Icon(Icons.grid_view, color: Colors.white),
        title: const Text('Advanced Trade', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: const [
          Icon(Icons.notifications_none, color: Colors.white),
          SizedBox(width: 15),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(15),
            child: Container(
              height: 50,
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(15),
              ),
              child: const TextField(
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'Search for a market',
                  hintStyle: TextStyle(color: Colors.grey),
                  prefixIcon: Icon(Icons.search, color: Colors.grey),
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
          _buildFilterChips(),
          Expanded(
            child: ListView(
              children: [
                _buildMarketItem(context, 'BTC-USD', 'Vol 38.24K', '$62,998.00', '- 0.20%'),
                _buildMarketItem(context, 'ETH-USD', 'Vol 263.92K', '$3,225.04', '- 0.26%'),
                _buildMarketItem(context, 'SOL-USD', 'Vol 1.2M', '$171.23', '+ 1.45%'),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Spot'),
          BottomNavigationBarItem(icon: Icon(Icons.show_chart), label: 'Derivatives'),
          BottomNavigationBarItem(icon: Icon(Icons.pie_chart_outline), label: 'Portfolio'),
          BottomNavigationBarItem(icon: Icon(Icons.assignment_outlined), label: 'Orders'),
          BottomNavigationBarItem(icon: Icon(Icons.percent), label: 'Earn'),
        ],
      ),
    );
  }

  Widget _buildFilterChips() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: Row(
        children: ['All pairs', 'Watchlist', 'USD (USDC)', 'BTC', 'DAI'].map((label) {
          bool isFirst = label == 'All pairs';
          return Container(
            margin: const EdgeInsets.only(right: 10),
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            decoration: BoxDecoration(
              color: isFirst ? Colors.white : Colors.grey[900],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              label,
              style: TextStyle(color: isFirst ? Colors.black : Colors.white, fontWeight: FontWeight.bold),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildMarketItem(BuildContext context, String symbol, String vol, String price, String change) {
    bool isDown = change.contains('-');
    return ListTile(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => StockDetailsScreen(
          symbol: symbol.split('-')[0],
          price: price,
          change: change,
          isPredictedUp: !isDown,
        )));
      },
      leading: CircleAvatar(
        backgroundColor: Colors.grey[900],
        child: const Icon(Icons.currency_bitcoin, color: Colors.orange, size: 20),
      ),
      title: Text(symbol, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      subtitle: Text(vol, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(price, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(isDown ? Icons.arrow_drop_down : Icons.arrow_drop_up, color: isDown ? Colors.red : Colors.green, size: 20),
              Text(change, style: TextStyle(color: isDown ? Colors.red : Colors.green, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}
