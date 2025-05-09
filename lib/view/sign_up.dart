import 'package:architrack/view/sign_in.dart';
import 'package:architrack/widget/buttom.dart';
import 'package:architrack/widget/textfield.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';


class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.only(top: 30),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextFieldWidget(text: 'Full Name'),
              TextFieldWidget(text: 'Email'),
              TextFieldWidget(
                text: 'Password',
                icon: Icon(Icons.visibility_off_outlined),
              ),
              TextFieldWidget(text: 'Confirm Password'),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                child: ButtonWidget(text: 'sign up'),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 5),
                child: _buildDividerWithText('OR'),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    CircleAvatar(backgroundImage: AssetImage('assets/images.png')),
                    SizedBox(width: 8),
                    CircleAvatar(backgroundImage: AssetImage('assets/google-plus-940316_1280.webp')),
                    SizedBox(width: 8),
                    CircleAvatar(backgroundImage: AssetImage('assets/images.jpeg')),
                  ],
                ),
              ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Have an Account?'),
                    GestureDetector(
                      onTap: () {
                        Get.to(SignInPage());
                      },
                      child: Text(
                        ' Sign in ',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.amber[600],
                          
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDividerWithText(String text) {
    return Row(
      children: <Widget>[
        const Expanded(child: Divider()),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Text(text),
        ),
        const Expanded(child: Divider()),
      ],
    );
  }
}
