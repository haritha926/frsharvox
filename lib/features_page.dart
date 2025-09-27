import 'package:flutter/material.dart';

class FeaturesPage extends StatefulWidget {
  const FeaturesPage({super.key});

  @override
  State<FeaturesPage> createState() => _FeaturesPageState();
}

class _FeaturesPageState extends State<FeaturesPage> {
  bool featuresEnabled = false; // Toggle to enable/disable all functions

  // 1. Future timestamp messaging
  void futureTimestampMessaging() {
    if (!featuresEnabled) return;
    print("Future timestamp messaging running...");
    // Your existing code here
  }

  // 2. Sender-controlled image privacy
  void senderControlledImagePrivacy() {
    if (!featuresEnabled) return;
    print("Sender-controlled image privacy running...");
    // Your existing code here
  }

  // 3. Self-destruct group chat
  void selfDestructGroupChat() {
    if (!featuresEnabled) return;
    print("Self-destruct group chat running...");
    // Your existing code here
  }

  // 4. Bad-gesture reporting system
  void badGestureReporting() {
    if (!featuresEnabled) return;
    print("Bad-gesture reporting running...");
    // Your existing code here
  }

  // 5. Tap to connect
  void tapToConnect() {
    if (!featuresEnabled) return;
    print("Tap to connect running...");
    // Your existing code here
  }

  // 6. Room-only Wi-Fi messaging
  void roomOnlyWifiMessaging() {
    if (!featuresEnabled) return;
    print("Room-only Wi-Fi messaging running...");
    // Your existing code here
  }

  // 7. Auto-delete message feature
  void autoDeleteMessage() {
    if (!featuresEnabled) return;
    print("Auto-delete message feature running...");
    // Your existing code here
  }

  // 8. Offline messaging
  void offlineMessaging() {
    if (!featuresEnabled) return;
    print("Offline messaging running...");
    // Your existing code here
  }

  // 9. Current location sharing
  void currentLocationSharing() {
    if (!featuresEnabled) return;
    print("Current location sharing running...");
    // Your existing code here
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Feature Control Page")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Master toggle
            SwitchListTile(
              title: const Text("Enable All Features"),
              value: featuresEnabled,
              onChanged: (val) {
                setState(() {
                  featuresEnabled = val;
                });
              },
            ),
            const SizedBox(height: 20),

            // Buttons to manually trigger features
            ElevatedButton(
              onPressed: futureTimestampMessaging,
              child: const Text("Future Timestamp Messaging"),
            ),
            ElevatedButton(
              onPressed: senderControlledImagePrivacy,
              child: const Text("Sender-controlled Image Privacy"),
            ),
            ElevatedButton(
              onPressed: selfDestructGroupChat,
              child: const Text("Self-destruct Group Chat"),
            ),
            ElevatedButton(
              onPressed: badGestureReporting,
              child: const Text("Bad-gesture Reporting"),
            ),
            ElevatedButton(
              onPressed: tapToConnect,
              child: const Text("Tap to Connect"),
            ),
            ElevatedButton(
              onPressed: roomOnlyWifiMessaging,
              child: const Text("Room-only Wi-Fi Messaging"),
            ),
            ElevatedButton(
              onPressed: autoDeleteMessage,
              child: const Text("Auto-delete Messages"),
            ),
            ElevatedButton(
              onPressed: offlineMessaging,
              child: const Text("Offline Messaging"),
            ),
            ElevatedButton(
              onPressed: currentLocationSharing,
              child: const Text("Current Location Sharing"),
            ),
          ],
        ),
      ),
    );
  }
}
