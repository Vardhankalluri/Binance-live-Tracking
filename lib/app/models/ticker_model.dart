class TickerData {
  final double price;
  final double quantity;
  final int time;

  TickerData({
    required this.price,
    required this.quantity,
    required this.time,
  });

  factory TickerData.fromJson(Map<String, dynamic> json) {
    return TickerData(
      price: double.parse(json['p']),
      quantity: double.parse(json['q']),
      time: json['T'],
    );
  }
}
