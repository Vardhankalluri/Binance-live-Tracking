import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/ticker_controller.dart';

class CoinListPage extends StatelessWidget {
  final TickerController controller = Get.find();
  final List<String> allCoins = [
    'btcusdt',
    'ethusdt',
    'bnbusdt',
    'adausdt',
    'xrpusdt',
  ];
  final RxList<String> filteredCoins = <String>[].obs;

  CoinListPage({Key? key}) : super(key: key) {
    filteredCoins.addAll(allCoins);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Select Coin"),
        backgroundColor: Colors.black,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: const InputDecoration(
                hintText: "Search coin...",
                border: OutlineInputBorder(),
              ),
              onChanged: (query) {
                filteredCoins.value = allCoins
                    .where((coin) => coin.contains(query.toLowerCase()))
                    .toList();
              },
            ),
          ),
          Expanded(
            child: Obx(() => ListView.builder(
              itemCount: filteredCoins.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(filteredCoins[index].toUpperCase()),
                  onTap: () {
                    controller.connectToTicker(filteredCoins[index]);
                    Get.back();
                  },
                );
              },
            )),
          )
        ],
      ),
    );
  }
}
