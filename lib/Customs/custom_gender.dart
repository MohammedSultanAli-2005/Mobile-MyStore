import 'package:flutter/material.dart';

class CustomGenderE extends StatefulWidget {
  final String label;
  final int lines;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  const CustomGenderE({
    super.key,
    required this.label,
    this.lines = 1,
    this.controller,
    this.validator,
  });

  @override
  State<CustomGenderE> createState() => _CustomGenderEState();
}

class _CustomGenderEState extends State<CustomGenderE> {
  String? selectGender;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autovalidateMode: AutovalidateMode.onUnfocus,
      validator: widget.validator,
      controller: widget.controller,
      decoration: InputDecoration(
        suffixIcon: PopupMenuButton<String>(
          icon: Icon(Icons.arrow_drop_down, color: Colors.red),
          onSelected: (value) {
            setState(() {
              widget.controller?.text = value;
            });
          },
          itemBuilder: (context) => const [
            PopupMenuItem(value: "Male", child: Text("Male")),
            PopupMenuItem(value: "Female", child: Text("Female")),
          ],
        ),

        prefixIcon: Icon(Icons.person, color: Colors.red),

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
        labelText: widget.label,
      ),
      minLines: widget.lines,
      maxLines: widget.lines > 1 ? widget.lines * 2 : 1,
    );
  }
}
