import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// 日付入力部品
class DateField extends StatefulWidget {
  final FocusNode? focusNode;
  final String label;
  final DateTime? dt;
  final DateTime? firstDate;
  final Function(DateTime) onChanged;

  const DateField({
    super.key,
    this.focusNode,
    required this.label,
    this.dt,
    this.firstDate,
    required this.onChanged,
  });

  @override
  State<DateField> createState() => _DateFieldState();
}

class _DateFieldState extends State<DateField> {
  @override
  Widget build(BuildContext context) {
    var local = Localizations.localeOf(context).toString();
    var textEditingController = TextEditingController(
      text: widget.dt == null ? '' : DateFormat.yMd(local).format(widget.dt!),
    );

    return Row(
      children: [
        Flexible(
          child: TextField(
            controller: textEditingController,
            focusNode: widget.focusNode,
            readOnly: true,
            style: TextStyle(overflow: TextOverflow.ellipsis),
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: widget.label,
            ),
            onTap: _pickDate,
          ),
        ),
        IconButton(
          onPressed: _pickDate,
          icon: Icon(Icons.calendar_month_outlined),
        ),
      ],
    );
  }

  Future<void> _pickDate() async {
    var pickedDt = await showDatePicker(
      context: context,
      initialDate: widget.dt,
      firstDate: widget.firstDate ?? DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 365 * 3)),
    );
    if (pickedDt != null) {
      widget.onChanged(pickedDt);
    }
  }
}
