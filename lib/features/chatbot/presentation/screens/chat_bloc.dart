import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dash_chat_2/dash_chat_2.dart';
import '../../domain/usecse/chat_usecase.dart';
import 'chat_event.dart';
import 'chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final SendMessageUseCase useCase;

  final ChatUser bot = ChatUser(id: "2", firstName: "Chefie");

  List<ChatMessage> messages = [];

  ChatBloc(this.useCase) : super(ChatInitial()) {

    on<SendMessageEvent>((event, emit) async {

      // 1️⃣ Add user message
      messages.insert(0, event.message);

      // 2️⃣ Add temporary typing message
      final typingMessage = ChatMessage(
        user: bot,
        createdAt: DateTime.now(),
        text: "Thinking...",
      );

      messages.insert(0, typingMessage);

      emit(ChatLoaded(List.from(messages)));

      try {
        final reply = await useCase(event.message.text);

        // 3️⃣ Remove typing message
        messages.remove(typingMessage);

        // 4️⃣ Add real bot reply
        messages.insert(
          0,
          ChatMessage(
            user: bot,
            createdAt: DateTime.now(),
            text: reply,
          ),
        );

        emit(ChatLoaded(List.from(messages)));

      } catch (e) {
        messages.remove(typingMessage);

        emit(ChatError("Something went wrong", List.from(messages)));
      }
    });
  }
}