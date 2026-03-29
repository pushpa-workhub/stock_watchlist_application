import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stock_watchlist_app/model/stock_model.dart';
import 'package:stock_watchlist_app/view_model/stock_watchlist_view_moel.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<StockWatchlistViewMoel>().fetchData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<StockWatchlistViewMoel>();
    return Scaffold(
      appBar: _buildAppBar(),
      body: vm.isLoading
          ? Center(child: CircularProgressIndicator())
          : vm.error != null
          ? Center(child: Text(vm.error!))
          : ListView.builder(
              itemCount: vm.stocks.length,
              itemBuilder: (context, index) {
                final stock = vm.stocks[index];
                final changeValue = double.tryParse(stock.change) ?? 0;
                final isPositive = changeValue >= 0;
                return _buildListTile(context, stock, isPositive);
              },
            ),
    );
  }

  AppBar _buildAppBar() => AppBar(title: Text("Watchlist", style: TextStyle(color: Colors.orange.shade600),));

  Column _buildListTile(
    BuildContext context,
    StockModel stock,
    bool isPositive,
  ) {
    return Column(
      children: [
        ListTile(
          leading: CircleAvatar(child: Text(stock.name[0])),
          title: Text(stock.name),
          subtitle: Text(stock.symbol),
          trailing: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(stock.price),
              Text(stock.change),
              Text(
                "${stock.percentChange}%",
                style: TextStyle(color: isPositive ? Colors.green : Colors.red),
              ),
            ],
          ),
          onTap: () {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(stock.symbol)));
          },
        ),
        Divider(height: 1, thickness: 0.5, color: Colors.grey),
      ],
    );
  }
}
