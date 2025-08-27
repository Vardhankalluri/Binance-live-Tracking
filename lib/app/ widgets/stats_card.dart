// import 'package:flutter/material.dart';
// import '../models/ticker_stats.dart';
//
// class StatsCard extends StatelessWidget {
//   final TickerStats stats;
//
//   const StatsCard({Key? key, required this.stats}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     final bool isUp = stats.priceChangePercent >= 0;
//
//     return Card(
//       color: const Color(0xFF1D1E33),
//       margin: const EdgeInsets.all(12),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               "24H Change: ${stats.priceChangePercent.toStringAsFixed(2)}%",
//               style: TextStyle(
//                 color: isUp ? Colors.green : Colors.red,
//                 fontSize: 16,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               "High: ${stats.highPrice}",
//               style: const TextStyle(color: Colors.white, fontSize: 14),
//             ),
//             Text(
//               "Low: ${stats.lowPrice}",
//               style: const TextStyle(color: Colors.white, fontSize: 14),
//             ),
//             Text(
//               "Volume: ${stats.volume.toStringAsFixed(2)}",
//               style: const TextStyle(color: Colors.white, fontSize: 14),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
