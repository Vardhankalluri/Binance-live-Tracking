class TradeModel {
  final String price;
  final String quantity;
  final int tradeTime;

  TradeModel({
    required this.price,
    required this.quantity,
    required this.tradeTime,
  });

  factory TradeModel.fromJson(Map<String, dynamic> json) {
    return TradeModel(
      price: json['p'] ?? '0',
      quantity: json['q'] ?? '0',
      tradeTime: json['T'] ?? 0,
    );
  }
}
