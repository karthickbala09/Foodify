import 'package:dash_chat_2/dash_chat_2.dart';

abstract class ChatState {}

class ChatInitial extends ChatState {}

class ChatLoading extends ChatState {
  final List<ChatMessage> messages;

  ChatLoading(this.messages);
}

class ChatLoaded extends ChatState {
  final List<ChatMessage> messages;

  ChatLoaded(this.messages);
}

class ChatError extends ChatState {
  final String error;
  final List<ChatMessage> messages;

  ChatError(this.error, this.messages);
}