import 'dart:convert';
import 'package:get/get.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:http/http.dart' as http;
import '../models/trade_model.dart';

class TickerController extends GetxController {
  WebSocketChannel? channel;

  var selectedPair = 'btcusdt'.obs;
  var trade = TradeModel(price: '0', quantity: '0', tradeTime: 0).obs;
  var previousPrice = '0'.obs;

  var priceChangePercent = '0'.obs;
  var highPrice = '0'.obs;
  var lowPrice = '0'.obs;
  var volume = '0'.obs;

  RxList<String> logs = <String>[].obs;

  void connectToTicker(String pair) {
    selectedPair.value = pair;
    channel?.sink.close();
    channel = WebSocketChannel.connect(
      Uri.parse('wss://stream.binance.com:9443/ws/$pair@trade'),
    );

    _addLog("Connecting to $pair...");
    fetch24HourStats(pair);

    channel!.stream.listen((data) {
      final jsonData = json.decode(data);
      if (jsonData['e'] == 'trade') {
        previousPrice.value = trade.value.price;
        trade.value = TradeModel.fromJson(jsonData);
      }
      _addLog("Received: $jsonData");
    }, onError: (error) {
      _addLog("WebSocket error: $error");
    }, onDone: () {
      _addLog("WebSocket connection closed");
    });
  }

  Future<void> fetch24HourStats(String pair) async {
    try {
      final url = Uri.parse(
          'https://api.binance.com/api/v3/ticker/24hr?symbol=${pair.toUpperCase()}');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        priceChangePercent.value = data['priceChangePercent'].toString();
        highPrice.value = data['highPrice'].toString();
        lowPrice.value = data['lowPrice'].toString();
        volume.value = data['volume'].toString();
        _addLog("24hr Stats Updated");
      } else {
        _addLog("Failed to fetch 24hr stats: ${response.statusCode}");
      }
    } catch (e) {
      _addLog("Error fetching 24hr stats: $e");
    }
  }

  void sendMessage(String message) {
    if (channel != null) {
      channel!.sink.add(message);
      _addLog("Sent: $message");
    } else {
      _addLog("WebSocket not connected");
    }
  }

  void subscribeToPair(String pair) {
    final message = jsonEncode({
      "method": "SUBSCRIBE",
      "params": ["$pair@trade"],
      "id": 1
    });
    sendMessage(message);
  }

  void unsubscribeFromPair(String pair) {
    final message = jsonEncode({
      "method": "UNSUBSCRIBE",
      "params": ["$pair@trade"],
      "id": 2
    });
    sendMessage(message);
  }

  void _addLog(String message) {
    logs.add("[${DateTime.now().toIso8601String()}] $message");
    if (logs.length > 100) logs.removeAt(0);
  }

  @override
  void onInit() {
    connectToTicker(selectedPair.value);
    super.onInit();
  }

  @override
  void onClose() {
    channel?.sink.close();
    super.onClose();
  }
}
