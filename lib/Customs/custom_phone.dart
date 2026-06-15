import 'package:flutter/material.dart';

class CustomPhone extends StatelessWidget {
  final String label;
  final int lines;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final TextInputType? keybourd;

  const CustomPhone({
    super.key,
    required this.label,
    this.lines = 1,
    this.controller,
    this.validator,
    this.keybourd,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: keybourd,
      autovalidateMode: AutovalidateMode.onUnfocus,
      validator: validator,
      controller: controller,
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.phone_android, color: Colors.red),
        filled: true,
        fillColor: Colors.grey.shade200,
        alignLabelWithHint: true,
        border: WidgetStateInputBorder.resolveWith((state) {
          if (state.contains(WidgetState.focused)) {
            return OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey.shade400, width: 1.5),
            );
          }
          return OutlineInputBorder(borderSide: BorderSide.none);
        }),
        labelText: label,
      ),
      minLines: lines,
      maxLines: lines > 1 ? lines * 2 : 1,
    );
  }
}
