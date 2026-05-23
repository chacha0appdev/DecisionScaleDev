import 'package:decision_scale/l10n/gen/l10n.dart';
import 'package:decision_scale/screen/item/add_consider_item_screen.dart';
import 'package:decision_scale/screen/unit/text_list_form_field.dart';
import 'package:flutter/material.dart';

/// Step2（理由／魅力 入力）
class Step2Screen extends StatefulWidget {
  final AddConsiderItemEntity entity;
  final EdgeInsetsGeometry padding;
  final GlobalKey<FormState> formKey2;
  final FocusNode focusNodeStep2;
  final Function next;

  const Step2Screen({
    super.key,
    required this.entity,
    required this.padding,
    required this.formKey2,
    required this.focusNodeStep2,
    required this.next,
  });

  @override
  State<Step2Screen> createState() => _Step2State();
}

class _Step2State extends State<Step2Screen>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return Form(
      key: widget.formKey2,
      child: SingleChildScrollView(
        controller: ScrollController(),
        child: Padding(
          padding: widget.padding,
          child: Column(
            spacing: 10,
            children: [
              Text(
                L10n.of(context)!.add_item_description2,
                style: TextStyle(
                  fontSize: 20,
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
              ),
              // 理由／魅力入力
              TextListFormField(
                focusNode: widget.focusNodeStep2,
                initValue: widget.entity.considerReasons,
                validator: (value) {
                  if ((value == null) || (value.length < 3)) {
                    return L10n.of(context)!.item_reasons_validation_message;
                  }
                  widget.entity.considerReasons.clear();
                  widget.entity.considerReasons.addAll(value);
                  return null;
                },
              ),
              TextButton(
                onPressed: () {
                  if (!widget.formKey2.currentState!.validate()) {
                    return;
                  }
                  widget.next();
                },
                child: Text(
                  L10n.of(context)!.next,
                  style: TextStyle(
                    fontSize: 16,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
