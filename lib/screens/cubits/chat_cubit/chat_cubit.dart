import 'package:chat_app_clean/constants.dart';
import 'package:chat_app_clean/models/masseges.dart';
import 'package:chat_app_clean/screens/cubits/chat_cubit/chat_state.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit() : super(ChatInitial());
  CollectionReference messages = FirebaseFirestore.instance.collection(
    kmessagescollection,
  );
  List<Massages> messagesList = [];
  void sendMessage({required String message, required String email}) {
    messages.add({'message': message, 'time': DateTime.now(), 'id': email});
  }

  void getMessage() {
    messages.orderBy('time', descending: true).snapshots().listen((event) {
      messagesList.clear();
      for (var doc in event.docs) {
        messagesList.add(Massages.fromJson(doc));
      }
      emit(ChatSuccess(messages: messagesList));
    });
  }
}
