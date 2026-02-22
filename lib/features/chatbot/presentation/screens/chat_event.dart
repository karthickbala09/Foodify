import 'package:dash_chat_2/dash_chat_2.dart';

abstract class ChatEvent {}

/// Triggered when user sends a message
class SendMessageEvent extends ChatEvent {
  final ChatMessage message;

  SendMessageEvent(this.message);
}