import 'package:flutter/material.dart';
import '../future_toggles.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool futureMessaging = false;
  bool imagePrivacy = false;
  bool selfDestruct = false;
  bool reportingSystem = false;
  bool tapToConnect = false;
  bool roomWifiMessaging = false;
  bool autoDelete = false;
  bool offlineMessaging = false;
  bool currentLocation = false;

  Widget _buildSwitchTile(
      String title, String subtitle, bool value, ValueChanged<bool> onChanged) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.green, width: 1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: SwitchListTile(
        activeColor: Colors.greenAccent,
        title: Text(
          title,
          style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: Colors.green, fontSize: 12),
        ),
        value: value,
        onChanged: onChanged,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          // Top bar with back arrow + title
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: Colors.green, width: 1)),
            ),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.green),
                  onPressed: () => Navigator.pop(context),
                ),
                const SizedBox(width: 8),
                const Text(
                  "Settings",
                  style: TextStyle(
                    color: Colors.green,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // Settings list
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(top: 8, bottom: 20),
              children: [
                _buildSwitchTile(
                  "Future Timestamp Messaging",
                  "Schedule messages to be delivered later.",
                  futureMessaging,
                  (val) {
                    setState(() => futureMessaging = val);
                    futureMessagingEnabled.value = val;
                  },
                ),
                _buildSwitchTile(
                  "Sender-controlled Image Privacy",
                  "Sender decides if receiver can save images.",
                  imagePrivacy,
                  (val) {
                    setState(() => imagePrivacy = val);
                    imagePrivacyEnabled.value = val;
                  },
                ),
                _buildSwitchTile(
                  "Self-destruct Group Chat",
                  "Group messages disappear automatically.",
                  selfDestruct,
                  (val) {
                    setState(() => selfDestruct = val);
                    selfDestructEnabled.value = val;
                  },
                ),
                _buildSwitchTile(
                  "Bad CS Reporting System",
                  "Report harmful content directly from chats.",
                  reportingSystem,
                  (val) {
                    setState(() => reportingSystem = val);
                    reportingEnabled.value = val;
                  },
                ),
                _buildSwitchTile(
                  "Tap to Connect",
                  "Connect instantly by tapping phones.",
                  tapToConnect,
                  (val) {
                    setState(() => tapToConnect = val);
                    tapToConnectEnabled.value = val;
                  },
                ),
                _buildSwitchTile(
                  "Room-only WiFi Messaging",
                  "Chat with people on same WiFi without internet.",
                  roomWifiMessaging,
                  (val) {
                    setState(() => roomWifiMessaging = val);
                    roomWifiEnabled.value = val;
                  },
                ),
                _buildSwitchTile(
                  "Auto-delete Messages",
                  "Messages disappear after 24 hours.",
                  autoDelete,
                  (val) {
                    setState(() => autoDelete = val);
                    autoDeleteEnabled.value = val;
                  },
                ),
                _buildSwitchTile(
                  "Offline Messaging",
                  "Send messages offline, they sync when online.",
                  offlineMessaging,
                  (val) {
                    setState(() => offlineMessaging = val);
                    offlineMessagingEnabled.value = val;
                  },
                ),
                _buildSwitchTile(
                  "Current Location Sharing",
                  "Share your real-time location with friends.",
                  currentLocation,
                  (val) {
                    setState(() => currentLocation = val);
                    currentLocationEnabled.value = val;
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
