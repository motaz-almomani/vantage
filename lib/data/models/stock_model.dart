class StockModel {
  final String symbol;
  final String companyName;
  final double currentPrice;
  final double changePercentage;

  StockModel({
    required this.symbol,
    required this.companyName,
    required this.currentPrice,
    required this.changePercentage,
  });

  factory StockModel.fromJson(Map<String, dynamic> json) {
    return StockModel(
      symbol: json['symbol'],
      companyName: json['companyName'],
      currentPrice: (json['currentPrice'] as num).toDouble(),
      changePercentage: (json['changePercentage'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'symbol': symbol,
      'companyName': companyName,
      'currentPrice': currentPrice,
      'changePercentage': changePercentage,
    };
  }
}
