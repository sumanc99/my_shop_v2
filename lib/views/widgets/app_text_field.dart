import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppTextField extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final String? errorText;
  final ValueChanged<String>? onChanged;
  final bool obscureText;
  final TextInputType keyboardType;
  final bool enabled;
  final String? initialValue;
  final List<TextInputFormatter>? inputFormatters;

  const AppTextField({
    super.key,
    required this.controller,
    required this.labelText,
    this.errorText,
    this.onChanged,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.enabled = true,
    this.initialValue,
    this.inputFormatters
  });

  @override
  Widget build(BuildContext context) {

    if (initialValue != null && controller.text.isEmpty) {
      controller.text = initialValue!;
    }
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: labelText,
        errorText: errorText,
        filled: false,
      ),
      obscureText: obscureText,
      keyboardType: keyboardType,
      onChanged: onChanged,
      inputFormatters: inputFormatters,
    );
  }
}
