import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/message_model.dart';

class FirestoreMessageDataSource {
  final FirebaseFirestore _fs = FirebaseFirestore.instance;

  Stream<List<MessageModel>> watchMessages(String chatId) {
    return _fs
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .orderBy('createdAt', descending: false)
        .snapshots()
        .map((s) => s.docs.map((d) => MessageModel.fromDoc(d)).toList());
  }

  Future<void> addMessage(String chatId, MessageModel m) async {
    await _fs.collection('chats').doc(chatId).collection('messages').add(m.toMap());
    await _fs.collection('chats').doc(chatId).set({
      'lastMessage': {
        'text': m.text,
        'senderId': m.senderId,
        'createdAt': m.createdAt
      },
    }, SetOptions(merge: true));
  }
}