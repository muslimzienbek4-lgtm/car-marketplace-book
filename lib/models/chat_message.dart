class ChatMessage {
  final String text;
  final String sender;
  final DateTime createdAt;

  ChatMessage({
    required this.text,
    required this.sender,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'text': text,
      'sender': sender,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory ChatMessage.fromMap(Map<String, dynamic> map) {
    return ChatMessage(
      text: map['text'] ?? '',
      sender: map['sender'] ?? '',
      createdAt: DateTime.parse(map['createdAt']),
    );
  }
}