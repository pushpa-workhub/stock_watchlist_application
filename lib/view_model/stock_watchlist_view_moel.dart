import 'package:flutter/material.dart';
import 'package:stock_watchlist_app/api_service/api_service.dart';
import 'package:stock_watchlist_app/model/stock_model.dart';

class StockWatchlistViewMoel extends ChangeNotifier {
  final ApiService api = ApiService();

  List<StockModel> stocks = [];
  bool isLoading = false;
  String? error;

  Future<void> fetchData() async {
    try {
      isLoading = true;
      notifyListeners();
      stocks = await api.fetchData();
      isLoading = false;
      notifyListeners();
    } catch (e) {
      error = e.toString();
      isLoading = false;
      notifyListeners();
    }
  }
}
