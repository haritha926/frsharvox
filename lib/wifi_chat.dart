import 'dart:io';
import 'dart:convert';

class WifiChat {
  RawDatagramSocket? _socket;
  final int port = 45454; // any port number
  final Function(String) onMessage;

  WifiChat({required this.onMessage});

  /// Start listening for messages
  Future<void> start() async {
    _socket = await RawDatagramSocket.bind(InternetAddress.anyIPv4, port);
    print("Listening on ${_socket!.address.address}:$port");

    _socket!.broadcastEnabled = true;

    _socket!.listen((event) {
      if (event == RawSocketEvent.read) {
        final datagram = _socket!.receive();
        if (datagram != null) {
          final message = utf8.decode(datagram.data);
          onMessage(message);
        }
      }
    });
  }

  /// Send message to everyone in the local Wi-Fi
  void sendMessage(String text) {
    final data = utf8.encode(text);
    _socket?.send(data, InternetAddress("255.255.255.255"), port);
  }

  void stop() {
    _socket?.close();
  }
}
