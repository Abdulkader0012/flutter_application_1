
import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;

  final IconData? prefixIcon;
  final Color? prefixIconColor;
  final IconData? suffixIcon;
  final Color? suffixIconColor;

  final Color? fillColor;
  final TextInputType keyboardType;
  final VoidCallback? onSuffixPressed;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.hintText,
    this.prefixIcon,
    this.prefixIconColor,
    this.suffixIcon,
    this.suffixIconColor,
    this.fillColor,
    this.onSuffixPressed,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      style: const TextStyle(color: Colors.white),
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(color: Colors.white54, fontSize: 18),

        prefixIcon: prefixIcon != null
            ? Icon(prefixIcon, color: prefixIconColor ?? Colors.white70)
            : null,

        suffixIcon: suffixIcon != null
            ? IconButton(
          icon: Icon(suffixIcon, color: suffixIconColor ?? Colors.white70),
          onPressed: onSuffixPressed,
        )
            : null,

        filled: true,
        fillColor: fillColor ?? Colors.white.withOpacity(0.08),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),

        // Borders
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: Colors.white24),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: Color(0xFF6A00FF), width: 1.5),
        ),
      ),
    );
  }
}