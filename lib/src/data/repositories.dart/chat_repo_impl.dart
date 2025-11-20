import 'package:chat_app/src/data/datasources/firestore_msg_datasource.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../domain/repositories/chat_repository.dart';
import '../../domain/entities/message_entity.dart';
import '../models/message_model.dart';

class ChatRepositoryImpl implements ChatRepository {
  final FirestoreMessageDataSource ds;
  ChatRepositoryImpl(this.ds);

  @override
  Stream<List<MessageEntity>> watchMessages(String chatId) => 
      ds.watchMessages(chatId);

  @override
  Future<void> sendMessage(String chatId, String text) async {
    final u = FirebaseAuth.instance.currentUser;
    if (u == null) throw Exception('Not signed in');
    final m = MessageModel(
      id: '',
      senderId: u.uid,
      senderName: u.displayName ?? (u.email ?? 'You'),
      text: text,
      createdAt: DateTime.now(),
    );
    await ds.addMessage(chatId, m);
  }
}