class PredictionModel {
  final String stockSymbol;
  final double predictedPrice;
  final double confidenceScore; // e.g., 0.85 for 85%
  final String trend; // Up or Down
  final DateTime targetDate;

  PredictionModel({
    required this.stockSymbol,
    required this.predictedPrice,
    required this.confidenceScore,
    required this.trend,
    required this.targetDate,
  });

  factory PredictionModel.fromJson(Map<String, dynamic> json) {
    return PredictionModel(
      stockSymbol: json['stockSymbol'],
      predictedPrice: (json['predictedPrice'] as num).toDouble(),
      confidenceScore: (json['confidenceScore'] as num).toDouble(),
      trend: json['trend'],
      targetDate: DateTime.parse(json['targetDate']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'stockSymbol': stockSymbol,
      'predictedPrice': predictedPrice,
      'confidenceScore': confidenceScore,
      'trend': trend,
      'targetDate': targetDate.toIso8601String(),
    };
  }
}
