import '../entities/message_entity.dart';

abstract class ChatRepository {
  Stream<List<MessageEntity>> watchMessages(String chatId);
  Future<void> sendMessage(String chatId, String text);
}