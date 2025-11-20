import '../repositories/chat_repository.dart';

class SendMessageUseCase {
  final ChatRepository repo;
  SendMessageUseCase(this.repo);
  
  Future<void> call(String chatId, String text) => repo.sendMessage(chatId, text);
}