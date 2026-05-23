import 'package:decision_scale/l10n/gen/l10n.dart';
import 'package:decision_scale/repository/app_database.dart';
import 'package:decision_scale/screen/window_size.dart';
import 'package:decision_scale/service/consider_item_service.dart';
import 'package:flutter/material.dart';

Future<bool?> showEvaluationDialog(
  BuildContext context,
  ConsiderItemService considerItemService,
  ConsiderItem considerItem,
) async {
  return await showDialog<bool>(
    context: context,
    builder: (context) {
      return AlertDialog(
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        content: EvaluationScreen(
          considerItemService: considerItemService,
          considerItem: considerItem,
        ),
      );
    },
  );
}

class EvaluationScreen extends StatefulWidget {
  final ConsiderItemService considerItemService;
  final ConsiderItem considerItem;

  const EvaluationScreen({
    super.key,
    required this.considerItemService,
    required this.considerItem,
  });

  @override
  State<EvaluationScreen> createState() => _EvaluationState();
}

class _EvaluationState extends State<EvaluationScreen> {
  late BoxDecoration _boxDecoration;
  final _reasonMap = <ConsiderReason, int>{};

  @override
  void initState() {
    var reasons = widget.considerItemService.getReasons(widget.considerItem.id);
    for (var reason in reasons) {
      _reasonMap[reason] = reason.evaluation;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    _boxDecoration = BoxDecoration(
      color: Theme.of(context).colorScheme.secondaryContainer,
      borderRadius: BorderRadius.circular(10),
      boxShadow: [
        BoxShadow(
          color: Colors.black26,
          spreadRadius: 0.2,
          blurRadius: 10,
          offset: Offset(5, 5),
        ),
      ],
    );
    var reasons = widget.considerItemService.getReasons(widget.considerItem.id);

    return Column(
      children: [
        Flexible(
          child: SingleChildScrollView(
            controller: ScrollController(),
            child: Padding(
              padding: EdgeInsetsGeometry.only(left: 5, right: 5, bottom: 10),
              child: Column(
                spacing: 10,
                children: [
                  // 検討事項情報
                  _createConsiderItemInfo(context),
                  // 検討理由のリスト表示
                  _createReasonList(context, reasons),
                  SizedBox(height: 50),
                ],
              ),
            ),
          ),
        ),
        // 登録ボタン
        TextButton(
          child: Text(
            L10n.of(context)!.register,
            style: TextStyle(
              fontSize: 20,
              decoration: TextDecoration.underline,
            ),
          ),
          onPressed: () async {
            await widget.considerItemService.registerConsiderReason(_reasonMap);
            if (context.mounted) Navigator.of(context).pop(true);
          },
        ),
      ],
    );
  }

  Widget _createConsiderItemInfo(BuildContext context) {
    return Container(
      width: WindowSize.screenWidth! * 0.95,
      padding: EdgeInsets.only(left: 10, top: 5, right: 10, bottom: 5),
      decoration: _boxDecoration,
      child: Column(
        spacing: 5,
        children: [
          Text(
            widget.considerItem.title,
            style: TextStyle(
              fontSize: 28,
              color: Theme.of(context).colorScheme.onPrimaryContainer,
            ),
            softWrap: true,
          ),
          Padding(
            padding: EdgeInsetsGeometry.only(left: 20),
            child: Text(
              'A: ${widget.considerItem.decisionA}',
              style: TextStyle(fontSize: 20),
            ),
          ),
          Padding(
            padding: EdgeInsetsGeometry.only(left: 20),
            child: Text(
              'B: ${widget.considerItem.decisionB}',
              style: TextStyle(fontSize: 20),
            ),
          ),
        ],
      ),
    );
  }

  Widget _createReasonList(BuildContext context, List<ConsiderReason> reasons) {
    // 評価値を文字に変換
    var evaluationTexts = L10n.of(context)!.evaluation_texts.split('/');
    var children = <Widget>[];
    for (var reason in reasons) {
      var radioList = <Widget>[];
      for (var i = 1; i <= 5; i++) {
        radioList.add(
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('$i'),
              Radio<int>(
                value: i,
                visualDensity: const VisualDensity(
                  vertical: VisualDensity.minimumDensity,
                ),
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
            ],
          ),
        );
      }
      children.add(
        Container(
          padding: EdgeInsets.only(top: 5),
          child: Column(
            spacing: 5,
            children: [
              Text(
                reason.title,
                style: TextStyle(
                  fontSize: 18,
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
              ),
              Container(
                color: Theme.of(context).colorScheme.surfaceContainerHigh,
                child: Column(
                  children: [
                    Text(
                      evaluationTexts[_reasonMap[reason]! - 1],
                      style: TextStyle(fontSize: 14),
                    ),
                    RadioGroup<int>(
                      groupValue: _reasonMap[reason],
                      onChanged: (value) {
                        setState(() {
                          _reasonMap[reason] = value!;
                        });
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: radioList,
                      ),
                    ),
                  ],
                ),
              ),
              Divider(),
            ],
          ),
        ),
      );
    }

    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(left: 5, top: 10, right: 5, bottom: 5),
      decoration: _boxDecoration,
      child: Column(
        spacing: 5,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            L10n.of(context)!.evaluation_title,
            style: TextStyle(fontSize: 14),
          ),
          Container(
            margin: EdgeInsets.all(5),
            padding: EdgeInsets.all(5),
            decoration: BoxDecoration(
              border: BoxBorder.all(color: Colors.grey[600]!, width: 0.5),
            ),
            child: Column(children: children),
          ),
        ],
      ),
    );
  }
}
