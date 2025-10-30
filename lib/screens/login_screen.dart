import 'package:flutter/material.dart';
import 'package:login_app/common_widgets/custom_button.dart';
import 'package:login_app/common_widgets/custom_text_button.dart';
import 'package:login_app/common_widgets/custom_text_field.dart';
import 'package:login_app/screens/sign_up_screen.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _userNameController = TextEditingController();

  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Center(
              child: Text(
                'Login Screen',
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
              labelText: 'Enter User Name',
              hintText: 'User Name',
            ),
            const SizedBox(
              height: 40,
            ),
            CustomTextField(
              controller: _passwordController,
              labelText: 'Enter Password:',
              hintText: 'Password',
              isSuffixAvailable: true,
            ),
            const SizedBox(
              height: 100,
            ),
            CustomButton(
                onTap: (){
                },
                buttonText: 'Login'
            ),
            Padding(
              padding: const EdgeInsets.only(top: 40),
              child: CustomTextButton(
                  onTap: (){
                          Navigator.push(context,
                              MaterialPageRoute(
                                  builder: (context) => const SignUpScreen()));
                  },
                  buttonText: 'Move to the Sign UP')

            ),

          ],
        ),
      ),
    );
  }
}
