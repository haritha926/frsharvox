import 'package:flutter/material.dart';

class GroupPage extends StatefulWidget {
  const GroupPage({super.key});

  @override
  State<GroupPage> createState() => _GroupPageState();
}

class _GroupPageState extends State<GroupPage> {
  // Dummy people (profile images + names)
  final List<Map<String, String>> people = [
    {"name": "Alice", "avatar": "https://i.pravatar.cc/150?img=1"},
    {"name": "Bob", "avatar": "https://i.pravatar.cc/150?img=2"},
    {"name": "Charlie", "avatar": "https://i.pravatar.cc/150?img=3"},
    {"name": "Diana", "avatar": "https://i.pravatar.cc/150?img=4"},
    {"name": "Eve", "avatar": "https://i.pravatar.cc/150?img=5"},
  ];

  // Dummy chats (same people as above)
  final List<Map<String, String>> chats = [
    {"user": "Alice", "message": "Hey!"},
    {"user": "Bob", "message": "Meeting at 5?"},
    {"user": "Charlie", "message": "I’ll join later."},
    {"user": "Diana", "message": "Sounds good 👍"},
    {"user": "Eve", "message": "See you soon!"},
  ];

  // Track selected chats
  final Map<int, bool> selectedChats = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // 🔹 Top status bar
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

            // 🔹 Back button + Heading
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.green),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    "Group Chat",
                    style: TextStyle(
                      color: Colors.green,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // 🔹 Top row of people (avatars only inside a box)
            Container(
              padding: const EdgeInsets.all(8),
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.green, width: 1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: people.map((person) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: CircleAvatar(
                      radius: 22,
                      backgroundImage: NetworkImage(person["avatar"]!),
                    ),
                  );
                }).toList(),
              ),
            ),

            // 🔹 Chats (as selectable rectangular cards with green borders)
            Expanded(
              child: ListView.builder(
                itemCount: chats.length,
                itemBuilder: (context, index) {
                  final chat = chats[index];
                  final isSelected = selectedChats[index] ?? false;

                  return Container(
                    margin:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.green, // ✅ always green
                        width: 1.5,
                      ),
                      borderRadius: BorderRadius.zero, // rectangle shape
                    ),
                    child: CheckboxListTile(
                      side: const BorderSide(color: Colors.green, width: 2),
                      activeColor: Colors.green, // ✅ box filled green
                      checkColor: Colors.green,  // ✅ tick color green
                      title: Text(
                        chat["user"]!,
                        style: const TextStyle(
                            color: Colors.green, fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        chat["message"]!,
                        style: const TextStyle(color: Colors.white70),
                      ),
                      value: isSelected,
                      onChanged: (val) {
                        setState(() => selectedChats[index] = val ?? false);
                      },
                    ),
                  );
                },
              ),
            ),

            // 🔹 Confirm Button (rectangle outline, small width, green text only)
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Align(
                alignment: Alignment.center,
                child: SizedBox(
                  width: 180, // reduced width
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.green, width: 2),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.zero, // rectangle
                      ),
                    ),
                    onPressed: () {
                      final chosen = selectedChats.entries
                          .where((entry) => entry.value)
                          .map((e) => chats[e.key]["user"])
                          .toList();

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            chosen.isEmpty
                                ? "No people selected"
                                : "Selected: ${chosen.join(", ")}",
                          ),
                        ),
                      );
                    },
                    child: const Text(
                      "Confirm",
                      style: TextStyle(
                        color: Colors.green, // ✅ only text is green
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
