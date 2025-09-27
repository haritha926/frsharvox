import 'dart:io';

void main() async {
  final List<Socket> clients = [];

  final server = await ServerSocket.bind(InternetAddress.anyIPv4, 4567);
  print('Server running on ${server.address.address}:${server.port}');

  server.listen((client) {
    print('Client connected: ${client.remoteAddress.address}');
    clients.add(client);

    client.listen((data) {
      final message = String.fromCharCodes(data).trim();
      print('${client.remoteAddress.address}: $message');

      // Broadcast to all other clients
      for (var c in clients) {
        if (c != client) {
          c.write('${client.remoteAddress.address}: $message\n');
        }
      }
    }, onDone: () {
      clients.remove(client);
      print('Client disconnected: ${client.remoteAddress.address}');
    });
  });
}