import 'package:flutter/material.dart';
import 'package:frsharvox/pages/account_delete_page.dart';
import 'package:frsharvox/pages/block_page.dart';
import 'package:frsharvox/pages/family_page.dart';
import 'package:frsharvox/pages/nfc_page.dart';
import 'package:frsharvox/pages/qrcode_page.dart';
import 'package:frsharvox/pages/share_page.dart';
import 'package:frsharvox/pages/wifi_page.dart';
import 'chatpage.dart';
import 'pages/add.dart';
import 'group_page.dart';
import 'package:frsharvox/pages/profile_page.dart';
import 'pages/settings_page.dart';

class ChatHomePage extends StatelessWidget {
  const ChatHomePage({super.key});

  // Top status + app bar
  Widget _buildTopBar() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          child: Row(
            children: const [
              Text("9:30 AM", style: TextStyle(color: Colors.green, fontSize: 14)),
              Spacer(),
              Icon(Icons.wifi, color: Colors.green, size: 18),
              SizedBox(width: 6),
              Icon(Icons.battery_full, color: Colors.green, size: 18),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(vertical: 6),
          decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: Colors.green, width: 1)),
          ),
          child: const Center(
            child: Text(
              "FRSHAR VoX",
              style: TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
                fontSize: 18,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // NFC Tap Icon (custom stacked)
  Widget nfcTapIcon() {
    return Stack(
      alignment: Alignment.center,
      children: [
        const Icon(Icons.nfc, color: Colors.green, size: 26),
        const Positioned(
          top: 0,
          child: Icon(Icons.wifi, color: Colors.green, size: 12),
        ),
      ],
    );
  }

  // Navigation handler
  void _navigateTo(BuildContext context, int index) {
    switch (index) {
      case 0: // Profile
        Navigator.push(context, MaterialPageRoute(builder: (_) => ProfilePage()));
        break;
      case 1: // Add
        Navigator.push(context, MaterialPageRoute(builder: (_) => AddPeoplePage()));
        break;
      case 2: // Chat (open a default chat)
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ChatPage(friendName: "Chat", avatarUrl: "")),
        );
        break;
      case 3: // Group
        Navigator.push(context, MaterialPageRoute(builder: (_) => GroupPage()));
        break;
      case 4: // Family
        Navigator.push(context, MaterialPageRoute(builder: (_) => FamilyPage()));
        break;
      case 5: // Wi-Fi
        Navigator.push(context, MaterialPageRoute(builder: (_) => WifiPage()));
        break;
      case 6: // NFC
        Navigator.push(context, MaterialPageRoute(builder: (_) => NFCPage()));
        break;
      case 7: // QR Code
        Navigator.push(context, MaterialPageRoute(builder: (_) => QRCodePage()));
        break;
      case 8: // Block
        Navigator.push(context, MaterialPageRoute(builder: (_) => BlockPage()));
        break;
      case 9: // Share
        Navigator.push(context, MaterialPageRoute(builder: (_) => SharePage()));
        break;
      case 10: // Account Delete
        Navigator.push(context, MaterialPageRoute(builder: (_) => AccountDeletePage()));
        break;
      case 11: // Settings
        Navigator.push(context, MaterialPageRoute(builder: (_) => SettingsPage()));
        break;
      case 12: // Logout
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text("Logout"),
            content: const Text("Do you want to logout?"),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Cancel"),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                child: const Text("Logout"),
              ),
            ],
          ),
        );
        break;
    }
  }

  // Sidebar with icons
  Widget _buildSidebar(BuildContext context) {
    final icons = [
      Icons.account_circle,
      Icons.add_circle,
      Icons.chat,
      Icons.group,
      Icons.groups, // Family
      Icons.wifi,
      nfcTapIcon(),
      Icons.qr_code,
      Icons.block,
      Icons.share,
      Icons.person_remove,
      Icons.settings,
      Icons.logout,
    ];

    return Container(
      width: 60,
      decoration: const BoxDecoration(
        border: Border(right: BorderSide(color: Colors.green, width: 1)),
      ),
      child: ListView.builder(
        itemCount: icons.length,
        padding: const EdgeInsets.symmetric(vertical: 20),
        itemBuilder: (context, index) {
          final icon = icons[index];
          return InkWell(
            onTap: () => _navigateTo(context, index),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: icon is Widget
                  ? icon
                  : Icon(icon as IconData, color: Colors.green, size: 26),
            ),
          );
        },
      ),
    );
  }

  // Chat list
  Widget _buildChatList(BuildContext context) {
    final chats = [
      {"name": "Person 1", "time": "1:23 PM", "avatar": "https://i.pravatar.cc/100?img=1"},
      {"name": "Person 2", "time": "2:30 PM", "avatar": "https://i.pravatar.cc/100?img=2"},
      {"name": "Person 3", "time": "4:30 PM", "avatar": "https://i.pravatar.cc/100?img=3"},
      {"name": "Person 4", "time": "8:00 AM", "avatar": "https://i.pravatar.cc/100?img=4"},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: chats.length,
      itemBuilder: (context, index) {
        final chat = chats[index];
        return InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ChatPage(
                  friendName: chat["name"]!,
                  avatarUrl: chat["avatar"]!,
                ),
              ),
            );
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.green, width: 1),
              borderRadius: BorderRadius.circular(6),
              color: Colors.black,
            ),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(chat["avatar"]!),
                  radius: 20,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    chat["name"]!,
                    style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                  ),
                ),
                Text(
                  chat["time"]!,
                  style: const TextStyle(color: Colors.green, fontSize: 13),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          _buildTopBar(),
          Expanded(
            child: Row(
              children: [
                _buildSidebar(context),
                Expanded(child: _buildChatList(context)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
