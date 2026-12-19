import 'package:flutter/material.dart';
class CustomTextField extends StatelessWidget {
  final String label;
  final String hint;
  final IconData icon;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;
  final bool obscureText;
  final Widget? suffixIcon;
  final int maxLines;

  const CustomTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.icon,
    required this.controller,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.suffixIcon,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    final bool isMultiline = maxLines > 1;

    return TextFormField(
      controller: controller,
      validator: validator,

      keyboardType: isMultiline
          ? TextInputType.multiline
          : keyboardType,

      obscureText: obscureText,

      maxLines: obscureText ? 1 : maxLines,

      textInputAction: isMultiline
          ? TextInputAction.newline
          : TextInputAction.next,

      decoration: InputDecoration(
        labelText: label,
        hintText: hint,

        prefixIcon: Icon(
          icon,
          color: const Color(0xFF2A7DE1),
        ),

        suffixIcon: suffixIcon,
      ),
    );
  }
}