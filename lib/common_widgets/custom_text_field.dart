import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  final TextEditingController controller;
  final String labelText;
  final String hintText;
  final bool isSuffixAvailable;
  const CustomTextField({
    super.key,
    required this.controller,
    required this.labelText,
    required this.hintText,
      this.isSuffixAvailable = false,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool isObscure = false;

  @override
  Widget build(BuildContext context) {
    return  TextField(
      controller: widget.controller,
      obscureText: isObscure,
      decoration: InputDecoration(
        labelText: widget.labelText,
        hintText: widget.hintText,
        suffixIcon: widget.isSuffixAvailable ? IconButton(
          onPressed: () {
            setState(() {
              isObscure = !isObscure;
            });
          },
          icon: const Icon(Icons.remove_red_eye_outlined),
        ) : const SizedBox.shrink() ,
      ),
    );
  }
}
