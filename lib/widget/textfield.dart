import 'package:flutter/material.dart';

class TextFieldWidget extends StatelessWidget {
  final String text;
  final Widget? icon;

  const TextFieldWidget({super.key, required this.text, this.icon});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: TextField(
        cursorColor: Colors.amber.shade600, // لون المؤشر
        style: TextStyle(color: Colors.amber.shade600), // لون النص عند الكتابة
        decoration: InputDecoration(
          labelText: text,
          labelStyle: MaterialStateTextStyle.resolveWith((states) {
            if (states.contains(MaterialState.focused)) {
              return TextStyle(
                color: Colors.amber.shade600,
                fontWeight: FontWeight.w600,
              );
            }
            return const TextStyle(color: Colors.grey);
          }),
          suffixIcon: icon,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: Colors.amber.shade600,
              width: 2.0,
            ),
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        ),
      ),
    );
  }
}
