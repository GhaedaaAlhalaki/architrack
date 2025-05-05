import 'package:architrack/widget/buttom.dart';
import 'package:architrack/widget/textfield.dart';
import 'package:flutter/material.dart';


class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: EdgeInsets.only(top: 50),
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextFieldWidget(text: 'Email'),
                TextFieldWidget(
                  text: 'Password',
                  icon: const Icon(Icons.visibility_outlined),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 0),
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 16),
                        child: Checkbox(
                          value: isChecked,
                          onChanged: (value) {
                            setState(() {
                              isChecked = value!;
                            });
                          },
                          fillColor: MaterialStateProperty.all(Colors.amber[600]),
                          side: const BorderSide(
                            color: Colors.grey, // لون الإطار عند uncheck
                            width: 1, // سماكة الإطار
                          ),
                        ),
                      ),
                      const Text('Remember me', style: TextStyle(fontSize: 16)),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16, right: 16, top: 5),
                  child: Row(
                    children: [
                      const Text('Did you forget the password?'),
                      GestureDetector(
                        onTap: () {
                          print("Have you forgotten the password?");
                        },
                        child: Text(
                          ' Rename it ',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.amber[600],
                         
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(top: 30),
                  child: ButtonWidget(text: 'sign in'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
