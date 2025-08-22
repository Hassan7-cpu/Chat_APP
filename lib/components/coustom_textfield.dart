import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CoustomTextField extends StatelessWidget {
  CoustomTextField(
      {super.key, required this.hint, this.onChanged, this.isObscure = false});
  String? hint;
  bool? isObscure;
  Function(String)? onChanged;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: isObscure!,
      validator: (value) {
        if (value!.isEmpty) {
          return 'Field is required';
        }
        return null;
      },
      onChanged: onChanged,
      decoration: InputDecoration(
        border: const OutlineInputBorder(),
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.white,
          ),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.white,
          ),
        ),
        labelStyle: const TextStyle(color: Colors.white),
        labelText: hint,
      ),
    );
  }
}
