import 'package:flutter/material.dart';
import '../data/models/stock_model.dart';
import '../data/repositories/stock_repository.dart';

class StockViewModel extends ChangeNotifier {
  final StockRepository _repository = StockRepository();
  List<StockModel> _stocks = [];
  bool _isLoading = false;

  List<StockModel> get stocks => _stocks;
  bool get isLoading => _isLoading;

  Future<void> fetchStocks() async {
    _isLoading = true;
    notifyListeners();

    _stocks = await _repository.getStocks();
    
    _isLoading = false;
    notifyListeners();
  }
}
