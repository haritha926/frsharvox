import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';

class ChatDetailPage extends StatefulWidget {
  final bool isServer;       // true = host, false = client
  final String? serverIp;    // Optional: used if client

  const ChatDetailPage({
    super.key,
    required this.isServer,
    this.serverIp,
  });

  @override
  State<ChatDetailPage> createState() => _ChatDetailPageState();
}

class _ChatDetailPageState extends State<ChatDetailPage> {
  final TextEditingController _controller = TextEditingController();
  final List<String> messages = [];
  ServerSocket? serverSocket;
  Socket? socket;
  final int port = 5000;
  String? localIp;

  @override
  void initState() {
    super.initState();
    if (widget.isServer) {
      startServer();
    } else {
      if (widget.serverIp != null) {
        connectToServer(widget.serverIp!);
      } else {
        addMessage("Error: No server IP provided!");
      }
    }
  }

  @override
  void dispose() {
    socket?.close();
    serverSocket?.close();
    super.dispose();
  }

  // ---------------- Server ----------------
  void startServer() async {
    try {
      serverSocket = await ServerSocket.bind(InternetAddress('0.0.0.0'), port);


      // Get local IP for clients
      localIp = serverSocket!.address.address;
      addMessage("Server started on $localIp:$port");

      serverSocket!.listen((client) {
        addMessage("Client connected: ${client.remoteAddress.address}");
        client.listen((data) {
          final msg = utf8.decode(data);
          addMessage("Client: $msg");
        });
      });
    } catch (e) {
      addMessage("Server error: $e");
    }
  }

  // ---------------- Client ----------------
  void connectToServer(String ip) async {
    try {
      socket = await Socket.connect(ip, port);
      addMessage("Connected to server $ip:$port");

      socket!.listen((data) {
        final msg = utf8.decode(data);
        addMessage("Server: $msg");
      });
    } catch (e) {
      addMessage("Connection error: $e");
    }
  }

  // ---------------- Send Message ----------------
  void sendMessage() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    if (widget.isServer) {
      // send to all connected clients
      serverSocket?.listen((client) {
        client.write(text);
      });
      addMessage("Server: $text");
    } else {
      socket?.write(text);
      addMessage("You: $text");
    }

    _controller.clear();
  }

  void addMessage(String msg) {
    setState(() {
      messages.add(msg);
    });
  }

  // ---------------- UI ----------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text(widget.isServer ? "Server Chat" : "Client Chat"),
      ),
      body: Column(
        children: [
          // Show server IP at the top if server
          if (widget.isServer && localIp != null)
            Container(
              padding: const EdgeInsets.all(8),
              color: Colors.grey[900],
              child: Text(
                "Server IP: $localIp",
                style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
              ),
            ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.symmetric(vertical: 4),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    messages[index],
                    style: const TextStyle(color: Colors.white),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            color: Colors.grey[900],
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      hintText: "Type a message...",
                      hintStyle: TextStyle(color: Colors.grey),
                      border: InputBorder.none,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send, color: Colors.green),
                  onPressed: sendMessage,
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
