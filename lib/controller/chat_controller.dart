import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'dart:io';

class ChatController extends GetxController {
  final RxList<Map<String, dynamic>> messages = <Map<String, dynamic>>[].obs;
  final Rx<WebSocket?> socket = Rx<WebSocket?>(null);

  final String userId;
  final String wsUrl;

  ChatController({required this.userId, required this.wsUrl});

  @override
  void onInit() {
    super.onInit();
    _connectWebSocket();
  }

  void _connectWebSocket() async {
    try {
      socket.value = await WebSocket.connect(wsUrl);
      socket.value?.listen((data) {
        messages.add({
          "type": "text",
          "content": data,
          "isMe": false,
          "time": DateFormat.Hm().format(DateTime.now()),
        });
      });
    } catch (e) {
      print("Error connecting to WebSocket: $e");
    }
  }

  void sendText(String text) {
    if (text.trim().isEmpty) return;
    socket.value?.add(text);

    messages.add({
      "type": "text",
      "content": text,
      "isMe": true,
      "time": DateFormat.Hm().format(DateTime.now()),
    });
  }

  @override
  void onClose() {
    socket.value?.close();
    super.onClose();
  }
}
