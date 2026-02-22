import '../repository/chat_repo.dart';

class SendMessageUseCase {
  final ChatRepository repository;

  SendMessageUseCase(this.repository);

  Future<String> call(String message) {
    return repository.sendMessage(message);
  }
}