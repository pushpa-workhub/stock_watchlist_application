import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/stock_model.dart';

class ApiService {
  final List<String> symbols = ["AAPL", "TSLA", "MSFT"];

  Future<List<StockModel>> fetchData() async {
    List<StockModel> stockList = [];

    for (String symbol in symbols) {
      await Future.delayed(Duration(seconds: 1));
      final response = await http.get(
        Uri.parse(
          'https://www.alphavantage.co/query?function=GLOBAL_QUOTE&symbol=$symbol&&apikey=7X66K06CM0RQ6UG0',
        ),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final quote = data['Global Quote'];
        if (quote != null) {
          stockList.add(StockModel.fromJson(quote));
        }
      } else {
        throw Exception("Failed to load data");
      }
    }
    return stockList;
  }
}
