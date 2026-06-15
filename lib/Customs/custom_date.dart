import 'package:flutter/material.dart';

class CustomDate extends StatefulWidget {
  final String label;
  final int lines;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  const CustomDate({
    super.key,
    required this.label,
    this.lines = 1,
    this.controller,
    this.validator,
  });

  @override
  State<CustomDate> createState() => _CustomDateState();
}

class _CustomDateState extends State<CustomDate> {
  DateTime date = DateTime.now();
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autovalidateMode: AutovalidateMode.onUnfocus,
      validator: widget.validator,
      controller: widget.controller,
      decoration: InputDecoration(
        suffixIcon: IconButton(
          onPressed: () async {
            DateTime? newwDate = await showDatePicker(
              context: context,
              initialDate: date,
              firstDate: DateTime(2000),
              lastDate: DateTime(2400),
            );
            if (newwDate == null) return;

            setState(() {
              date = newwDate;
              widget.controller?.text =
                  "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
            });
          },
          icon: Icon(Icons.arrow_drop_down, color: Colors.red),
        ),
        prefixIcon: Icon(Icons.date_range_outlined, color: Colors.red),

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
