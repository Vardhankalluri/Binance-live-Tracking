// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import '../models/ticker_stats.dart';
//
// class BinanceApiService {
//   static const String baseUrl = "https://api.binance.com/api/v3";
//
//   static Future<TickerStats> fetch24HrStats(String symbol) async {
//     final url = Uri.parse("$baseUrl/ticker/24hr?symbol=${symbol.toUpperCase()}");
//     final response = await http.get(url);
//
//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       return TickerStats.fromJson(data);
//     } else {
//       throw Exception("Failed to load 24hr stats");
//     }
//   }
// }
