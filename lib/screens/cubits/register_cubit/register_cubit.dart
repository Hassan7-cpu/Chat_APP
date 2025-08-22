// ignore_for_file: unused_catch_clause

import 'package:chat_app_clean/screens/cubits/register_cubit/register_state.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit() : super(RegisterInitial());

  Future<void> registeruser({
    required String email,
    required String password,
  }) async {
    emit(RegisterLoading());
    try {
      // ignore: unused_local_variable
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      emit(RegisterSuccess());
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        emit(RegisterFailure(errormessage: 'weak-password'));
      } else if (e.code == 'email-already-in-use') {
        emit(RegisterFailure(errormessage: 'email-already-in-use'));
      }
    } catch (e) {
      emit(RegisterFailure(errormessage: e.toString()));
    }
  }
}
