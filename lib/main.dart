import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stock_watchlist_app/view/dashboard_screen.dart';
import 'package:stock_watchlist_app/view_model/stock_watchlist_view_moel.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => StockWatchlistViewMoel(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: StockWatchListApp(),
      ),
    ),
  );
}

class StockWatchListApp extends StatelessWidget {
  const StockWatchListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return DashboardScreen();
  }
}
