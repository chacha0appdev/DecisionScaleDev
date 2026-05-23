import 'package:decision_scale/l10n/gen/l10n.dart';
import 'package:decision_scale/screen/item/add_consider_item_screen.dart';
import 'package:flutter/material.dart';

/// Step1（タイトル／決断A/B 入力）
class Step1Screen extends StatefulWidget {
  final AddConsiderItemEntity entity;
  final EdgeInsetsGeometry padding;
  final GlobalKey<FormState> formKey1;
  final FocusNode focusNodeStep1;
  final Function next;

  const Step1Screen({
    super.key,
    required this.entity,
    required this.padding,
    required this.formKey1,
    required this.focusNodeStep1,
    required this.next,
  });

  @override
  State<Step1Screen> createState() => _Step1State();
}

class _Step1State extends State<Step1Screen>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return Form(
      key: widget.formKey1,
      child: SingleChildScrollView(
        controller: ScrollController(),
        child: Padding(
          padding: widget.padding,
          child: Column(
            spacing: 10,
            children: [
              Text(
                L10n.of(context)!.add_item_description1,
                style: TextStyle(
                  fontSize: 20,
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
              ),
              // タイトル
              TextFormField(
                autofocus: true,
                focusNode: widget.focusNodeStep1,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: L10n.of(context)!.item_title,
                ),
                maxLength: 30,
                initialValue: widget.entity.title,
                validator: (value) {
                  // バリデーションチェック
                  if (value == null || value.isEmpty) {
                    return L10n.of(context)!.input_required_error;
                  }
                  widget.entity.title = value;
                  return null;
                },
              ),
              // 決断内容A
              TextFormField(
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: L10n.of(context)!.item_decision_a_title,
                ),
                maxLength: 30,
                initialValue: widget.entity.decisionA,
                validator: (value) {
                  // バリデーションチェック
                  if (value == null || value.isEmpty) {
                    return L10n.of(context)!.input_required_error;
                  }
                  widget.entity.decisionA = value;
                  return null;
                },
              ),
              // 決断内容B
              TextFormField(
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: L10n.of(context)!.item_decision_b_title,
                ),
                maxLength: 30,
                initialValue: widget.entity.decisionB,
                validator: (value) {
                  // バリデーションチェック
                  if (value == null || value.isEmpty) {
                    return L10n.of(context)!.input_required_error;
                  }
                  widget.entity.decisionB = value;
                  return null;
                },
              ),
              TextButton(
                onPressed: () {
                  if (!widget.formKey1.currentState!.validate()) {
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
