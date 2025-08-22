// ignore_for_file: unused_catch_clause

import 'package:chat_app_clean/screens/cubits/login-cubit/login_state.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  Future<void> loginuser({
    required String email,
    required String password,
  }) async {
    emit(LoginLoading());
    try {
      // ignore: unused_local_variable
      UserCredential userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);
      emit(LoginSuccess());
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        emit(LoginFailure(errormessage: 'user-not-found'));
      } else if (e.code == 'wrong-password') {
        emit(LoginFailure(errormessage: 'wrong-password'));
      } else if (e.code == 'invalid-email') {
        emit(LoginFailure(errormessage: 'invalid-email'));
      }
    } catch (e) {
      emit(LoginFailure(errormessage: e.toString()));
    }
  }
}
