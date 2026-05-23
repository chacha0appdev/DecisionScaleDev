import 'package:decision_scale/l10n/gen/l10n.dart';
import 'package:decision_scale/screen/item/add_consider_item_screen.dart';
import 'package:decision_scale/screen/unit/date_field.dart';
import 'package:decision_scale/service/consider_item_service.dart';
import 'package:flutter/material.dart';

/// Step3（最終判断日／評価頻度 入力）
class Step3Screen extends StatefulWidget {
  final ConsiderItemService considerItemService;
  final AddConsiderItemEntity entity;
  final EdgeInsetsGeometry padding;
  final GlobalKey<FormState> formKey3;
  final FocusNode focusNodeStep3;
  final Function next;

  const Step3Screen({
    super.key,
    required this.considerItemService,
    required this.entity,
    required this.padding,
    required this.formKey3,
    required this.focusNodeStep3,
    required this.next,
  });

  @override
  State<Step3Screen> createState() => _Step3State();
}

class _Step3State extends State<Step3Screen>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    var nowDate = DateTime.now();
    nowDate = DateTime(nowDate.year, nowDate.month, nowDate.day);

    return Form(
      key: widget.formKey3,
      child: SingleChildScrollView(
        controller: ScrollController(),
        child: Padding(
          padding: widget.padding,
          child: Column(
            spacing: 10,
            children: [
              Text(
                L10n.of(context)!.add_item_description3,
                style: TextStyle(
                  fontSize: 20,
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
              ),
              // 最終判断日
              DateField(
                focusNode: widget.focusNodeStep3,
                label: L10n.of(context)!.add_item_deadline_title,
                dt: widget.entity.deadlineDt,
                firstDate: nowDate.add(Duration(days: 3)),
                onChanged: (DateTime dt) {
                  setState(() {
                    widget.entity.deadlineDt = DateTime(
                      dt.year,
                      dt.month,
                      dt.day,
                    );
                  });
                },
              ),
              Padding(
                padding: EdgeInsetsGeometry.all(10),
                child: Text(
                  L10n.of(context)!.recommend_evaluation_frequency(
                    widget.considerItemService
                        .getRecommendedEvaluationFrequency(
                          widget.entity.deadlineDt,
                        ),
                  ),
                ),
              ),
              // 評価頻度
              Row(
                children: [
                  Flexible(
                    child: TextFormField(
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: L10n.of(
                          context,
                        )!.add_item_evaluation_frequency_title,
                      ),
                      maxLength: 2,
                      initialValue: widget.entity.evaluationFrequency
                          .toString(),
                      validator: (value) {
                        var days = widget.entity.deadlineDt
                            .difference(nowDate)
                            .inDays;
                        // バリデーションチェック
                        if (value == null || value.isEmpty) {
                          return L10n.of(context)!.input_required_error;
                        } else if ((int.parse(value) <= 0) ||
                            ((days - 1) < int.parse(value))) {
                          // 最終判断日までに1度も評価が行えない日数の場合
                          return L10n.of(
                            context,
                          )!.evaluation_frequency_error(days - 1);
                        }
                        widget.entity.evaluationFrequency = int.parse(value);
                        return null;
                      },
                    ),
                  ),
                  Padding(
                    padding: EdgeInsetsGeometry.all(10),
                    child: Text(
                      L10n.of(context)!.add_item_evaluation_frequency_suffix,
                    ),
                  ),
                ],
              ),
              TextButton(
                onPressed: () {
                  if (!widget.formKey3.currentState!.validate()) {
                    return;
                  }
                  widget.next();
                },
                child: Text(
                  L10n.of(context)!.register,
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
