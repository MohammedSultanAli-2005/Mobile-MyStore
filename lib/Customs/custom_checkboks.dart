import 'package:flutter/material.dart';

class CustomCheckbox extends StatefulWidget {
  final String text;
  final ValueChanged<bool>? onChanged;

  const CustomCheckbox({super.key, required this.text, this.onChanged});

  @override
  State<CustomCheckbox> createState() => _CustomCheckboxState();
}

class _CustomCheckboxState extends State<CustomCheckbox> {
  bool value = false;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        setState(() {
          value = !value;
        });
        widget.onChanged?.call(value);
      },
      child: Row(
        children: [
          Checkbox(
            value: value,
            onChanged: (val) {
              setState(() {
                value = val ?? false;
              });
              widget.onChanged?.call(value);
            },
          ),
          Expanded(child: Text(widget.text, style: TextStyle(fontSize: 14))),
        ],
      ),
    );
  }
}
