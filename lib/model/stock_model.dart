class StockModel {
  final String name;
  final String symbol;
  final String price;
  final String change;
  final String percentChange;

  StockModel({
    required this.name,
    required this.symbol,
    required this.price,
    required this.change,
    required this.percentChange,
  });

  factory StockModel.fromJson(Map<String, dynamic> json) {
    return StockModel(
      name: json['01. symbol'],
      symbol: json['01. symbol'],
      price: json['05. price'],
      change: json['09. change'],
      percentChange: json['10. change percent'],
    );
  }
}
