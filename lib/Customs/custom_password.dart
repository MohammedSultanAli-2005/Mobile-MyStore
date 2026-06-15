import 'package:flutter/material.dart';

class CustomPassword extends StatefulWidget {
  final String label;
  final int lines;
  final TextEditingController? controller;
  final String? Function(String?)? validator;

  const CustomPassword({
    super.key,
    required this.label,
    this.lines = 1,
    this.controller,
    this.validator,
  });

  @override
  State<CustomPassword> createState() => _CustomPasswordState();
}

class _CustomPasswordState extends State<CustomPassword> {
  bool _obscureText = true;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: TextFormField(
        autovalidateMode: AutovalidateMode.onUnfocus,
        validator: widget.validator,
        controller: widget.controller,
        obscureText: _obscureText,
        decoration: InputDecoration(
          prefixIcon: const Icon(Icons.lock_outline, color: Colors.red),

          suffixIcon: IconButton(
            icon: Icon(
              _obscureText ? Icons.visibility_off : Icons.visibility,
              color: Colors.red,
            ),
            onPressed: () {
              setState(() {
                _obscureText = !_obscureText;
              });
            },
          ),

          filled: true,
          fillColor: Colors.grey.shade200,
          alignLabelWithHint: true,
          border: WidgetStateInputBorder.resolveWith((state) {
            if (state.contains(WidgetState.focused)) {
              return OutlineInputBorder(
                borderSide: BorderSide(color: Colors.grey.shade400, width: 1.5),
              );
            }
            return const OutlineInputBorder(borderSide: BorderSide.none);
          }),
          labelText: widget.label,
        ),
        minLines: widget.lines,
        maxLines: widget.lines > 1 ? widget.lines * 2 : 1,
      ),
    );
  }
}
