// ignore_for_file: must_be_immutable, use_key_in_widget_constructors, use_build_context_synchronously, unused_label, avoid_types_as_parameter_names, non_constant_identifier_names

import 'package:chat_app_clean/components/coustom_textfield.dart';
import 'package:chat_app_clean/components/custom_button.dart';
import 'package:chat_app_clean/constants.dart';
import 'package:chat_app_clean/helper/showsnackbar.dart';
import 'package:chat_app_clean/screens/Registre_page.dart';
import 'package:chat_app_clean/screens/chat_page.dart';
import 'package:chat_app_clean/screens/cubits/chat_cubit/chat_cubit.dart';
import 'package:chat_app_clean/screens/cubits/login-cubit/login_cubit.dart';
import 'package:chat_app_clean/screens/cubits/login-cubit/login_state.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class LoginPage extends StatelessWidget {
  String? email;
  String? password;
  bool isloading = false;
  static String id = 'LoginPage';

  GlobalKey<FormState> formkey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginLoading) {
          isloading = true;
        } else if (state is LoginSuccess) {
          isloading = false;
          BlocProvider.of<ChatCubit>(context).getMessage();
          Navigator.pushNamed(context, ChatPage.id);
        } else if (state is LoginFailure) {
          isloading = false;
          ShowSnackBar(context, state.errormessage);
        }
      },
      builder: (context, State) => ModalProgressHUD(
        inAsyncCall: isloading,
        child: Scaffold(
          backgroundColor: kPrimaryColor,
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Form(
              key: formkey,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 100),
                    Image.asset('assets/images/scholar.png'),
                    const Text(
                      'Scholar Chat',
                      style: TextStyle(
                        fontSize: 32,
                        color: Colors.white,
                        fontFamily: 'pacifico',
                      ),
                    ),
                    const SizedBox(height: 100),
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Login In',
                        style: TextStyle(
                          fontSize: 24,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    CoustomTextField(
                      hint: 'Email',
                      onChanged: (p0) {
                        email = p0;
                      },
                    ),
                    const SizedBox(height: 8),
                    CoustomTextField(
                      isObscure: true,
                      hint: 'Password',
                      onChanged: (p0) {
                        password = p0;
                      },
                    ),
                    const SizedBox(height: 14),
                    CustomButton(
                      buttonname: 'Login In',
                      ontap: () async {
                        if (formkey.currentState!.validate()) {
                          BlocProvider.of<LoginCubit>(
                            context,
                          ).loginuser(email: email!, password: password!);
                        }
                      },
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Don\'t have an account?',
                          style: TextStyle(color: Colors.white),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pushNamed(context, RegisterPage.id);
                          },
                          child: const Text(
                            'Sign Up',
                            style: TextStyle(color: Color(0xffc7ede6)),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<UserCredential> loginuser() async {
    UserCredential userCredential = await FirebaseAuth.instance
        .signInWithEmailAndPassword(email: email!, password: password!);
    return userCredential;
  }
}
