class MessageEntity {
  final String id;
  final String senderId;
  final String senderName;
  final String text;
  final DateTime createdAt;
  final List<String> readBy;

  MessageEntity({
    required this.id,
    required this.senderId,
    required this.senderName,
    required this.text,
    required this.createdAt,
    this.readBy = const [],
  });
}