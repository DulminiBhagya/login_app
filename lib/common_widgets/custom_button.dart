import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final Function onTap;
  final String buttonText;
  const CustomButton({
    super.key,
    required this.onTap,
    required this.buttonText});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        onPressed: () => onTap(),
        style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blueAccent,
            fixedSize: Size(MediaQuery
                .of(context)
                .size
                .width, 50)),
        child: Text(buttonText,
          style: const TextStyle(color: Colors.white, fontSize: 18),));
  }
}
