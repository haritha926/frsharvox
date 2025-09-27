import 'package:flutter/material.dart';

class NewGroupPage extends StatefulWidget {
  const NewGroupPage({super.key});

  @override
  State<NewGroupPage> createState() => _NewGroupPageState();
}

class _NewGroupPageState extends State<NewGroupPage> {
  final TextEditingController _groupNameController = TextEditingController();
  final TextEditingController _groupDescriptionController = TextEditingController();

  // Sample contacts for adding to group
  List<Map<String, String>> contacts = [
    {"name": "Alice", "avatar": "https://i.pravatar.cc/100?img=5"},
    {"name": "Bob", "avatar": "https://i.pravatar.cc/100?img=6"},
    {"name": "Charlie", "avatar": "https://i.pravatar.cc/100?img=7"},
    {"name": "David", "avatar": "https://i.pravatar.cc/100?img=8"},
  ];

  List<Map<String, String>> selectedMembers = [];

  void toggleMember(Map<String, String> member) {
    setState(() {
      if (selectedMembers.contains(member)) {
        selectedMembers.remove(member);
      } else {
        selectedMembers.add(member);
      }
    });
  }

  void createGroup() {
    if (_groupNameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Group name cannot be empty")),
      );
      return;
    }
    if (selectedMembers.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Select at least one member")),
      );
      return;
    }

    // Simulate saving group
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Group '${_groupNameController.text}' created successfully!")),
    );

    // Clear fields
    _groupNameController.clear();
    _groupDescriptionController.clear();
    setState(() {
      selectedMembers.clear();
    });
  }

  Widget buildMemberTile(Map<String, String> member) {
    bool isSelected = selectedMembers.contains(member);
    return InkWell(
      onTap: () => toggleMember(member),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 5),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.green),
          borderRadius: BorderRadius.circular(5),
          color: isSelected ? Colors.green.withOpacity(0.2) : Colors.transparent,
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundImage: NetworkImage(member["avatar"]!),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                member["name"]!,
                style: const TextStyle(color: Colors.green),
              ),
            ),
            if (isSelected)
              const Icon(Icons.check_circle, color: Colors.green),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("New Group", style: TextStyle(color: Colors.green)),
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.green),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Group Name
            TextField(
              controller: _groupNameController,
              style: const TextStyle(color: Colors.green),
              decoration: InputDecoration(
                labelText: "Group Name",
                labelStyle: const TextStyle(color: Colors.green),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.green),
                  borderRadius: BorderRadius.circular(5),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.green),
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Group Description
            TextField(
              controller: _groupDescriptionController,
              style: const TextStyle(color: Colors.green),
              maxLines: 2,
              decoration: InputDecoration(
                labelText: "Description (optional)",
                labelStyle: const TextStyle(color: Colors.green),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.green),
                  borderRadius: BorderRadius.circular(5),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.green),
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Select Members
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Select Members",
                style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),
            Column(
              children: contacts.map(buildMemberTile).toList(),
            ),

            const SizedBox(height: 30),

            // Create Group Button
            ElevatedButton(
              onPressed: createGroup,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
              child: const Text("Create Group", style: TextStyle(color: Colors.black)),
            ),
          ],
        ),
      ),
    );
  }
}
