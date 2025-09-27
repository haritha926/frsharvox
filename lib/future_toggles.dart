import 'package:flutter/material.dart';

// Global feature toggles
ValueNotifier<bool> futureMessagingEnabled = ValueNotifier(false);
ValueNotifier<bool> imagePrivacyEnabled = ValueNotifier(false);
ValueNotifier<bool> selfDestructEnabled = ValueNotifier(false);
ValueNotifier<bool> reportingEnabled = ValueNotifier(false);
ValueNotifier<bool> tapToConnectEnabled = ValueNotifier(false);
ValueNotifier<bool> roomWifiEnabled = ValueNotifier(false);
ValueNotifier<bool> autoDeleteEnabled = ValueNotifier(false);
ValueNotifier<bool> offlineMessagingEnabled = ValueNotifier(false);
ValueNotifier<bool> currentLocationEnabled = ValueNotifier(false);
