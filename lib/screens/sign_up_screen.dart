import 'package:flutter/material.dart';
import 'package:login_app/common_widgets/custom_text_button.dart';
import 'package:login_app/common_widgets/custom_text_field.dart';

import '../common_widgets/custom_button.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  TextEditingController _userNameController = TextEditingController();

  TextEditingController _passwordController = TextEditingController();
  TextEditingController _confirmPasswordController = TextEditingController();
  bool isObscure = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Text(
                'Sign up',
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 30,
                    fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(
              height: 80,
            ),
            CustomTextField(
                controller: _userNameController,
                labelText: "Enter User Name:",
                hintText: "User Name"),
            const SizedBox(
              height: 40,
            ),
            CustomTextField(
              controller: _passwordController,
              labelText: "Enter Password:",
              hintText: "Password",
              isSuffixAvailable: true,
            ),
            const SizedBox(
              height: 40,
            ),
            CustomTextField(
              controller: _confirmPasswordController,
              labelText: "Confirm Password:",
              hintText: "Confirm Password:",
              isSuffixAvailable: true,
            ),
            const SizedBox(
              height: 100,
            ),
            CustomButton(onTap: () {},
                buttonText: 'Sign Up'),
            SizedBox(
              height: 100,
            ),
            CustomTextButton(
                onTap: (){
                  Navigator.pop(context);
                },
                buttonText: 'Go Back')
          ],
        ),
      ),
    );
  }
}
