import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../ widgets/candlestick_chart.dart';
import '../ widgets/price_card.dart';
import '../controllers/ticker_controller.dart';

class HomePage extends StatelessWidget {
  final TickerController controller = Get.put(TickerController());

  final List<String> allCoins = ['btcusdt', 'ethusdt', 'bnbusdt'];
  final RxList<String> filteredCoins = <String>[].obs;
  final TextEditingController searchController = TextEditingController();
  final RxString selectedCoin = 'btcusdt'.obs;

  HomePage({Key? key}) : super(key: key) {
    filteredCoins.assignAll(allCoins);
  }

  void _filterCoins(String query) {
    if (query.isEmpty) {
      filteredCoins.assignAll(allCoins);
    } else {
      filteredCoins.assignAll(
        allCoins.where((coin) => coin.toLowerCase().contains(query.toLowerCase())),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return DefaultTabController(
        length: filteredCoins.length,
        child: Scaffold(
          backgroundColor: const Color(0xFF0A0E21),
          appBar: AppBar(
            title: const Text("Binance Live Ticker"),
            backgroundColor: const Color(0xFF1D1E33),
            actions: [
              IconButton(
                icon: const Icon(Icons.search),
                onPressed: () => showSearchBar(context),
              ),
            ],
            bottom: filteredCoins.isNotEmpty
                ? TabBar(
              tabs: filteredCoins
                  .map((coin) => Tab(text: coin.toUpperCase()))
                  .toList(),
              onTap: (index) {
                controller.connectToTicker(filteredCoins[index]);
              },
            )
                : null,
          ),
          body: Column(
            children: [
              if (filteredCoins.isNotEmpty)
                Expanded(
                  child: TabBarView(
                    children: filteredCoins.map((coin) {
                      return Center(
                        child: Column(
                          children: [
                            const SizedBox(height: 20),
                            Obx(() => PriceCard(
                              price: controller.trade.value.price,
                              quantity: controller.trade.value.quantity,
                              previousPrice: controller.previousPrice.value,
                            )),
                            const SizedBox(height: 20),
                            Expanded(child: CandleStickChart(pair: coin)),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                )
              else
                const Center(
                  child: Text(
                    "No coins found",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
              const SizedBox(height: 10),
              _buildTwoWayUI(),
              const SizedBox(height: 10),
              _buildLogPanel(),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildTwoWayUI() {
    return Container(
      color: Colors.black54,
      padding: const EdgeInsets.all(10),
      child: Column(
        children: [
          const Text(
            "Two-Way Connection",
            style: TextStyle(color: Colors.white, fontSize: 16),
          ),
          const SizedBox(height: 10),
          Obx(() => DropdownButton<String>(
            dropdownColor: Colors.black,
            value: selectedCoin.value,
            onChanged: (value) {
              selectedCoin.value = value!;
            },
            items: allCoins
                .map((coin) => DropdownMenuItem(
              value: coin,
              child: Text(
                coin.toUpperCase(),
                style: const TextStyle(color: Colors.white),
              ),
            ))
                .toList(),
          )),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: () => controller.subscribeToPair(selectedCoin.value),
                child: const Text("Subscribe"),
              ),
              ElevatedButton(
                onPressed: () =>
                    controller.unsubscribeFromPair(selectedCoin.value),
                child: const Text("Unsubscribe"),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildLogPanel() {
    return Container(
      color: Colors.black87,
      height: 150,
      padding: const EdgeInsets.all(8),
      child: Obx(() {
        return ListView.builder(
          itemCount: controller.logs.length,
          itemBuilder: (context, index) {
            return Text(
              controller.logs[index],
              style: const TextStyle(color: Colors.green, fontSize: 12),
            );
          },
        );
      }),
    );
  }

  void showSearchBar(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF1D1E33),
                  borderRadius: BorderRadius.circular(15),
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      "Search Coins",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 15),
                    TextField(
                      controller: searchController,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: "Enter coin name (e.g., BTC)",
                        hintStyle: const TextStyle(color: Colors.white54),
                        filled: true,
                        fillColor: Colors.black45,
                        contentPadding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: Colors.white),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: Colors.blue),
                        ),
                      ),
                      onChanged: (value) {
                        _filterCoins(value);
                      },
                    ),
                    const SizedBox(height: 20),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {
                          searchController.clear();
                          _filterCoins("");
                          Navigator.pop(context);
                        },
                        child: const Text(
                          "Close",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
