class Message {
  final String? text;
  final String? imageUrl;
  final String sender;
  final DateTime timestamp;
  bool isSent;
  bool isScheduled;
  bool isSentToPeer;
  bool isImagePrivate;

  // For self-destruct group chat
  List<String> seenBy;       // User IDs who have seen this message
  List<String> groupMembers; // All group members
  bool isLocation; // new
  Map<String, double>? location; // new: {'lat': 0.0, 'lng': 0.0}

  Message({
    this.text,
    this.imageUrl,
    required this.sender,
    required this.timestamp,
    this.isSent = false,
    this.isScheduled = false,
    this.isSentToPeer = true,
    this.isImagePrivate = false,
    this.seenBy = const [],
    this.groupMembers = const [],
    this.isLocation = false,
    this.location,
  });
}
