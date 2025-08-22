import 'package:chat_app_clean/models/masseges.dart';

abstract class ChatState {}

class ChatInitial extends ChatState {}

class ChatSuccess extends ChatState {
  List<Massages> messages = [];
  ChatSuccess({required this.messages});
}
