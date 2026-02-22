import 'package:dash_chat_2/dash_chat_2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:vsflutter/core/constants/app_colors.dart';
import 'package:vsflutter/core/constants/app_text.dart';
import 'chat_bloc.dart';
import 'chat_event.dart';
import 'chat_state.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final ChatUser user = ChatUser(id: "1", firstName: "You");

    return Scaffold(
      backgroundColor: AppColors().secondarycolor,

      appBar: AppBar(
        backgroundColor: AppColors().primarycolor,
        title: AppText.assistant,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.bold,
        ),
        iconTheme: IconThemeData(
          color: Colors.white
        ),
      ),

      body: BlocBuilder<ChatBloc, ChatState>(
        builder: (context, state) {

          List<ChatMessage> messages = [];

          if (state is ChatLoaded) {
            messages = state.messages;
          } else if (state is ChatError) {
            messages = state.messages;
          }

          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: DashChat(
              currentUser: user,
              messages: messages,

              onSend: (message) {
                context.read<ChatBloc>()
                    .add(SendMessageEvent(message));
              },

              messageOptions: MessageOptions(
                currentUserContainerColor: Colors.deepPurpleAccent,
                containerColor: Colors.grey.shade300,
                currentUserTextColor: Colors.white,
                textColor: Colors.black,
                borderRadius: 16.r,
              ),

              inputOptions: InputOptions(
                inputDecoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.grey.shade200,
                  hintText: "Type your message...",
                  hintStyle: TextStyle(fontSize: 14.sp),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.r),
                    borderSide: BorderSide.none,
                  ),
                ),

                sendButtonBuilder: (onSend) {
                  return Container(
                    margin: EdgeInsets.symmetric(horizontal: 8.w),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors().primarycolor,
                    ),
                    child: IconButton(
                      icon: Icon(
                        Icons.send,
                        size: 20.sp,
                        color: AppColors().secondarycolor,
                      ),
                      onPressed: onSend,
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}