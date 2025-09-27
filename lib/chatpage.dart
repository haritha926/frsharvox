import 'dart:async';
import 'package:flutter/material.dart';
import 'future_toggles.dart'; // <-- ValueNotifier<bool> from your settings

class ChatPage extends StatefulWidget {
  final String friendName;
  final String avatarUrl;

  const ChatPage({
    super.key,
    required this.friendName,
    required this.avatarUrl,
  });

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final List<Map<String, dynamic>> _messages = [];
  final TextEditingController _controller = TextEditingController();

  DateTime? scheduledDate;
  TimeOfDay? scheduledTime;

  @override
  void initState() {
    super.initState();
    futureMessagingEnabled.addListener(_refresh);
  }

  void _refresh() => setState(() {});

  @override
  void dispose() {
    futureMessagingEnabled.removeListener(_refresh);
    _controller.dispose();
    super.dispose();
  }

  void _sendMessage() {
    if (_controller.text.trim().isEmpty) return;

    final now = DateTime.now();
    DateTime? scheduledDateTime;

    if (futureMessagingEnabled.value) {
      if (scheduledDate != null && scheduledTime != null) {
        scheduledDateTime = DateTime(
          scheduledDate!.year,
          scheduledDate!.month,
          scheduledDate!.day,
          scheduledTime!.hour,
          scheduledTime!.minute,
        );

        if (!scheduledDateTime.isAfter(now)) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Please select a future date & time!")),
          );
          return;
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Please select a date & time first!")),
        );
        return;
      }
    }

    final msg = {
      "text": _controller.text.trim(),
      "time": now,
      "status": scheduledDateTime != null ? "pending" : "sent",
      "scheduledTime": scheduledDateTime,
    };

    setState(() {
      _messages.add(msg);
      _controller.clear();
      scheduledDate = null;
      scheduledTime = null;
    });

    if (scheduledDateTime != null) {
      final delay = scheduledDateTime.difference(now);
      Timer(delay.isNegative ? Duration.zero : delay, () => _markAsSent(msg));
    }
  }

  void _markAsSent(Map<String, dynamic> msg) {
    setState(() {
      final index = _messages.indexOf(msg);
      if (index != -1) _messages[index]["status"] = "sent";
    });
  }

  Widget _buildMessage(Map<String, dynamic> msg) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.green[700],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              msg["text"],
              style: const TextStyle(
                color: Colors.black,
                fontFamily: "monospace",
              ),
            ),
            const SizedBox(width: 6),
            Icon(
              msg["status"] == "sent" ? Icons.done_all : Icons.schedule,
              size: 16,
              color: msg["status"] == "sent"
                  ? Colors.black
                  : Colors.yellowAccent,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickDate() async {
    DateTime now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: DateTime(now.year + 5),
    );
    if (picked != null) setState(() => scheduledDate = picked);
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) setState(() => scheduledTime = picked);
  }

  String? getScheduledLabel() {
    if (scheduledDate != null && scheduledTime != null) {
      return "${scheduledDate!.year}-${scheduledDate!.month.toString().padLeft(2, '0')}-${scheduledDate!.day.toString().padLeft(2, '0')} "
          "${scheduledTime!.hour.toString().padLeft(2, '0')}:${scheduledTime!.minute.toString().padLeft(2, '0')}";
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final scheduledLabel = getScheduledLabel();

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // Top status bar
            Container(
              color: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "9:41 AM",
                    style: TextStyle(
                      color: Colors.green,
                      fontFamily: "monospace",
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                      Icon(Icons.wifi, color: Colors.green, size: 18),
                      SizedBox(width: 6),
                      Icon(Icons.battery_full, color: Colors.green, size: 18),
                    ],
                  )
                ],
              ),
            ),

            // Friend name + avatar + back button
            Container(
              color: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.green),
                    onPressed: () => Navigator.pop(context),
                  ),
                  CircleAvatar(
                    radius: 18,
                    backgroundImage: NetworkImage(widget.avatarUrl),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    widget.friendName,
                    style: const TextStyle(
                      color: Colors.green,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      fontFamily: "monospace",
                    ),
                  ),
                ],
              ),
            ),

            // Chat messages
            Expanded(
              child: ListView.builder(
                itemCount: _messages.length,
                itemBuilder: (context, index) =>
                    _buildMessage(_messages[index]),
              ),
            ),

            // Bottom textfield + buttons
            Container(
              color: Colors.black,
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (scheduledLabel != null)
                    Text(
                      "Scheduled: $scheduledLabel",
                      style: const TextStyle(
                        color: Colors.greenAccent,
                        fontSize: 12,
                        fontFamily: "monospace",
                      ),
                    ),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.add, color: Colors.green),
                        onPressed: () {},
                      ),
                      Expanded(
                        child: TextField(
                          controller: _controller,
                          style: const TextStyle(
                            color: Colors.green,
                            fontFamily: "monospace",
                          ),
                          decoration: const InputDecoration(
                            hintText: "Enter message",
                            hintStyle: TextStyle(color: Colors.green),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      if (futureMessagingEnabled.value) ...[
                        PopupMenuButton(
                          icon: const Icon(Icons.calendar_month,
                              color: Colors.green, size: 22),
                          onSelected: (val) => _pickDate(),
                          itemBuilder: (context) => [
                            const PopupMenuItem(
                                value: "pick_date", child: Text("Pick Date")),
                          ],
                        ),
                        PopupMenuButton(
                          icon:
                              const Icon(Icons.timer, color: Colors.green, size: 22),
                          onSelected: (val) => _pickTime(),
                          itemBuilder: (context) => [
                            const PopupMenuItem(
                                value: "pick_time", child: Text("Pick Time")),
                          ],
                        ),
                      ],
                      IconButton(
                        icon: const Icon(Icons.send, color: Colors.green),
                        onPressed: _sendMessage,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
