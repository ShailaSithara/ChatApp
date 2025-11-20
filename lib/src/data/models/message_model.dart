import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/message_entity.dart';

class MessageModel extends MessageEntity {
  MessageModel({
    required String id,
    required String senderId,
    required String senderName,
    required String text,
    required DateTime createdAt,
    List<String> readBy = const [],
  }) : super(
          id: id,
          senderId: senderId,
          senderName: senderName,
          text: text,
          createdAt: createdAt,
          readBy: readBy,
        );

  factory MessageModel.fromDoc(QueryDocumentSnapshot doc) {
    final m = doc.data() as Map<String, dynamic>;
    final ts = m['createdAt'] as Timestamp?;
    return MessageModel(
      id: doc.id,
      senderId: m['senderId'] ?? '',
      senderName: m['senderName'] ?? '',
      text: m['text'] ?? '',
      createdAt: ts != null ? ts.toDate() : DateTime.now(),
      readBy: (m['readBy'] as List<dynamic>?)?.cast<String>() ?? [],
    );
  }

  Map<String, dynamic> toMap() => {
        'senderId': senderId,
        'senderName': senderName,
        'text': text,
        'createdAt': Timestamp.fromDate(createdAt),
        'readBy': readBy,
      };
}