// ignore_for_file: must_be_immutable, file_names

import 'package:chat_app_clean/components/coustom_textfield.dart';
import 'package:chat_app_clean/components/custom_button.dart';
import 'package:chat_app_clean/constants.dart';
import 'package:chat_app_clean/helper/showsnackbar.dart' show ShowSnackBar;
import 'package:chat_app_clean/screens/cubits/register_cubit/register_cubit.dart';
import 'package:chat_app_clean/screens/cubits/register_cubit/register_state.dart';
import 'package:chat_app_clean/screens/login_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class RegisterPage extends StatelessWidget {
  String? email;
  String? password;
  bool isloading = false;
  static String id = 'RegisterPage';
  final GlobalKey<FormState> formkey = GlobalKey();

  RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RegisterCubit, RegisterState>(
      listener: (context, state) {
        if (state is RegisterLoading) {
          isloading = true;
        } else if (state is RegisterSuccess) {
          isloading = false;
          Navigator.pushNamed(context, LoginPage.id);
        } else if (state is RegisterFailure) {
          isloading = false;
          ShowSnackBar(context, state.errormessage);
        }
      },
      builder: (context, state) {
        return ModalProgressHUD(
          inAsyncCall: isloading,
          child: Scaffold(
            backgroundColor: kPrimaryColor,
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Form(
                key: formkey,
                child: SingleChildScrollView(
                  child: Column(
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
                          'Register',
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
                        onChanged: (value) => email = value,
                      ),
                      const SizedBox(height: 8),
                      CoustomTextField(
                        isObscure: true,
                        hint: 'Password',
                        onChanged: (value) => password = value,
                      ),
                      const SizedBox(height: 14),
                      CustomButton(
                        buttonname: 'Register',
                        ontap: () async {
                          if (formkey.currentState!.validate()) {
                            BlocProvider.of<RegisterCubit>(
                              context,
                            ).registeruser(email: email!, password: password!);
                          }
                        },
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'Already have an account?',
                            style: TextStyle(color: Colors.white),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: const Text(
                              'Login',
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
        );
      },
    );
  }
}
