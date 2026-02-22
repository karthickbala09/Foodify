import '../../../../core/network/gemini_service.dart';
import '../../domain/repository/chat_repo.dart';

class ChatRepositoryImpl implements ChatRepository {
  final GeminiService service;

  ChatRepositoryImpl(this.service);

  @override
  Future<String> sendMessage(String message) {
    return service.getRecipeResponse(message);
  }
}