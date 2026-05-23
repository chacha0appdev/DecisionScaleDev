import 'package:decision_scale/l10n/gen/l10n.dart';
import 'package:decision_scale/repository/app_database.dart';
import 'package:decision_scale/repository/preference_util.dart';
import 'package:decision_scale/screen/item/step1_screen.dart';
import 'package:decision_scale/screen/item/step2_screen.dart';
import 'package:decision_scale/screen/item/step3_screen.dart';
import 'package:decision_scale/service/consider_item_service.dart';
import 'package:flutter/material.dart';

class AddConsiderItemScreen extends StatefulWidget {
  final AppDatabase database;
  final ConsiderItemService considerItemService;

  const AddConsiderItemScreen({
    super.key,
    required this.database,
    required this.considerItemService,
  });

  @override
  State<AddConsiderItemScreen> createState() => _AddConsiderItemState();
}

/// ConsiderItem作成用Entity
class AddConsiderItemEntity {
  String title = '';
  String decisionA = '';
  String decisionB = '';
  DateTime deadlineDt = DateTime.now();
  int evaluationFrequency = 0;
  List<String> considerReasons = [];
}

class _AddConsiderItemState extends State<AddConsiderItemScreen> {
  final _entity = AddConsiderItemEntity();
  final _pageController = PageController();
  final _formKey1 = GlobalKey<FormState>();
  final _formKey2 = GlobalKey<FormState>();
  final _formKey3 = GlobalKey<FormState>();
  final _focusNodeStep1 = FocusNode();
  final _focusNodeStep2 = FocusNode();
  final _focusNodeStep3 = FocusNode();
  int _stepNum = 1;

  @override
  void initState() {
    _entity.deadlineDt = DateTime.now().add(Duration(days: 30));
    _entity.evaluationFrequency = widget.considerItemService
        .getRecommendedEvaluationFrequency(_entity.deadlineDt);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PreferenceUtil.themeColor,
      body: Container(
        color: Theme.of(context).colorScheme.primaryContainer,
        child: _createConsiderItemList(context),
      ),
    );
  }

  Widget _createConsiderItemList(BuildContext context) {
    final padding = EdgeInsetsGeometry.only(
      left: 20,
      right: 20,
      top: 10,
      bottom: 20,
    );
    void nextPage() {
      _pageController.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }

    return Column(
      children: [
        // タイトル部
        _createTitle(context, nextPage),
        Flexible(
          child: PageView(
            controller: _pageController,
            physics: NeverScrollableScrollPhysics(),
            children: [
              // Step1（タイトル／選択肢 入力）
              Step1Screen(
                entity: _entity,
                padding: padding,
                formKey1: _formKey1,
                focusNodeStep1: _focusNodeStep1,
                next: nextPage,
              ),
              // Step2（理由 入力）
              Step2Screen(
                entity: _entity,
                padding: padding,
                formKey2: _formKey2,
                focusNodeStep2: _focusNodeStep2,
                next: nextPage,
              ),
              // Step3（最終判断日／評価頻度 入力）
              Step3Screen(
                considerItemService: widget.considerItemService,
                entity: _entity,
                padding: padding,
                formKey3: _formKey3,
                focusNodeStep3: _focusNodeStep3,
                next: () async {
                  // 登録処理
                  await widget.considerItemService.registerConsiderItem(
                    _entity,
                  );
                  // 次回評価時期/最終判断日の通知設定
                  await widget.considerItemService.resetNotification();

                  // Top画面へ戻る
                  if (context.mounted) Navigator.pop(context);
                },
              ),
            ],
            onPageChanged: (index) {
              setState(() {
                _stepNum = index + 1;
                // フォーカス移動
                _focusNodeStep1.unfocus();
                _focusNodeStep2.unfocus();
                _focusNodeStep3.unfocus();
                var focusNode = _stepNum == 1
                    ? _focusNodeStep1
                    : _stepNum == 2
                    ? _focusNodeStep2
                    : _focusNodeStep3;
                focusNode.requestFocus();
              });
            },
          ),
        ),
      ],
    );
  }

  /// タイトル部
  Widget _createTitle(BuildContext context, void Function() nextPage) {
    return Padding(
      padding: EdgeInsetsGeometry.only(top: 60),
      child: Align(
        alignment: Alignment.topCenter,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: IconButton(
                    onPressed: () {
                      if (_stepNum == 1) {
                        // Top画面へ戻る
                        Navigator.pop(context);
                      } else {
                        _pageController.previousPage(
                          duration: Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      }
                    },
                    icon: Icon(Icons.arrow_back_ios_new_outlined),
                  ),
                ),
                Text(
                  L10n.of(context)!.step_title(_stepNum),
                  style: TextStyle(
                    fontSize: 18,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),

                Align(
                  alignment: Alignment.topRight,
                  child: IconButton(
                    onPressed: (_stepNum != 3)
                        ? () {
                            var formKey = _stepNum == 1 ? _formKey1 : _formKey2;
                            if (!formKey.currentState!.validate()) {
                              // バリデーションエラーの場合は次へ行かない
                              return;
                            }
                            nextPage();
                          }
                        : null,
                    icon: Icon(Icons.arrow_forward_ios_outlined),
                  ),
                ),
              ],
            ),
            Divider(),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _focusNodeStep1.dispose();
    _focusNodeStep2.dispose();
    _focusNodeStep3.dispose();
    super.dispose();
  }
}
