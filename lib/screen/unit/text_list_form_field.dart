import 'package:flutter/material.dart';

class TextListFormField extends FormField<List<String>> {
  TextListFormField({
    super.key,
    FocusNode? focusNode,
    bool? readOnly = false,
    required List<String> initValue,
    super.validator,
  }) : super(
         builder: (state) =>
             build(state, focusNode, readOnly ?? false, initValue),
       );

  static Widget build(
    FormFieldState<List<String>> state,
    FocusNode? focusNode,
    bool readOnly,
    List<String> initValue,
  ) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: BoxBorder.all(color: Colors.grey[600]!, width: 0.5),
      ),
      child: Column(
        children: [
          Visibility(
            visible: state.hasError,
            child: Text(
              state.errorText ?? '',
              style: TextStyle(fontSize: 12, color: Colors.red),
            ),
          ),
          _TextList(
            focusNode: focusNode,
            readOnly: readOnly,
            autofocus: true,
            maxLength: 50,
            initValue: initValue,
            onChanged: (textList) {
              state.didChange(textList);
            },
          ),
        ],
      ),
    );
  }
}

class _TextList extends StatefulWidget {
  final FocusNode? focusNode;
  final bool readOnly;
  final bool autofocus;
  final int maxLength;
  final List<String> initValue;
  final Function(List<String>) onChanged;

  const _TextList({
    this.focusNode,
    required this.readOnly,
    required this.autofocus,
    required this.maxLength,
    required this.initValue,
    required this.onChanged,
  });

  @override
  State<_TextList> createState() => _TextListState();
}

class _TextListState extends State<_TextList> {
  List<String> textList = ['', '', '', '', ''];

  @override
  void initState() {
    textList.clear();
    textList.addAll(widget.initValue);
    for (int i = textList.length; i < 5; i++) {
      textList.add('');
    }

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      widget.onChanged(textList.where((value) => value.isNotEmpty).toList());
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    void onChangedHandler(int index, String? value) {
      textList[index] = value ?? '';
      widget.onChanged(textList.where((value) => value.isNotEmpty).toList());
    }

    return Column(
      children: [
        TextFormField(
          autofocus: widget.autofocus,
          focusNode: widget.focusNode,
          readOnly: widget.readOnly,
          maxLength: 50,
          initialValue: textList[0],
          onChanged: (value) => onChangedHandler(0, value),
        ),
        TextFormField(
          readOnly: widget.readOnly,
          maxLength: 50,
          initialValue: textList[1],
          onChanged: (value) => onChangedHandler(1, value),
        ),
        TextFormField(
          readOnly: widget.readOnly,
          maxLength: 50,
          initialValue: textList[2],
          onChanged: (value) => onChangedHandler(2, value),
        ),
        TextFormField(
          readOnly: widget.readOnly,
          maxLength: 50,
          initialValue: textList[3],
          onChanged: (value) => onChangedHandler(3, value),
        ),
        TextFormField(
          readOnly: widget.readOnly,
          maxLength: 50,
          initialValue: textList[4],
          onChanged: (value) => onChangedHandler(4, value),
        ),
      ],
    );
  }
}
