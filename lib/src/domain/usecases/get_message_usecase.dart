import '../repositories/chat_repository.dart';
import '../entities/message_entity.dart';

class GetMessagesUseCase {
  final ChatRepository repo;
  GetMessagesUseCase(this.repo);
  
  Stream<List<MessageEntity>> call(String chatId) => repo.watchMessages(chatId);
}