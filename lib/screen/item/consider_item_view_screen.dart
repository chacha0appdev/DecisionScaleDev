import 'dart:math';

import 'package:decision_scale/l10n/gen/l10n.dart';
import 'package:decision_scale/repository/app_database.dart';
import 'package:decision_scale/screen/dialog/hint.dart';
import 'package:decision_scale/screen/menu/floating_menu.dart';
import 'package:decision_scale/screen/window_size.dart';
import 'package:decision_scale/service/consider_item_service.dart';
import 'package:decision_scale/util/string_utils.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class ConsiderItemViewScreen extends StatefulWidget {
  final ConsiderItemService considerItemService;
  final ConsiderItem considerItem;

  const ConsiderItemViewScreen({
    super.key,
    required this.considerItemService,
    required this.considerItem,
  });

  @override
  State<ConsiderItemViewScreen> createState() => _ConsiderItemViewState();
}

class _ConsiderItemViewState extends State<ConsiderItemViewScreen> {
  final _floatingMenuController = FloatingMenuController();
  late BoxDecoration _boxDecoration;
  final _evaluationRateSpotsA = <FlSpot>[];
  final _evaluationRateSpotsB = <FlSpot>[];
  final _evaluationRateDates = <DateTime>[];
  bool _visibleGraph = true;
  int _aOrb = 0;
  bool _didDecision = false;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // グラフ作成
      _evaluationRateSpotsA.clear();
      _evaluationRateSpotsB.clear();
      var reasonMap = await widget.considerItemService.getReasonMap(
        widget.considerItem.id,
      );
      var i = 0;
      for (var date in reasonMap.keys) {
        var reasons = reasonMap[date]!;
        var rate = widget.considerItemService.calculateEvaluationRate(reasons);
        _evaluationRateSpotsA.add(
          FlSpot(i.toDouble(), (100 - rate).toDouble()),
        );
        _evaluationRateSpotsB.add(FlSpot(i.toDouble(), rate.toDouble()));
        _evaluationRateDates.add(date);
        i++;
      }
      setState(() {});
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // フローティングメニュー設定
    _floatingMenuController.setMenu(this, _createMenus());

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
    // 現在、最終判断時期であるか

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        title: null,
      ),
      body: SingleChildScrollView(
        controller: ScrollController(),
        child: Padding(
          padding: EdgeInsetsGeometry.only(left: 10, right: 10, bottom: 10),
          child: Column(
            spacing: 10,
            children: [
              // 検討項目情報
              _createConsiderItemInfo(context),
              // 評価情報
              _createEvaluationInfo(context),

              Stack(
                children: [
                  // 理由のリスト表示
                  _createReasonList(context, reasons),
                  // 欲しさの強さの変遷グラフ
                  _createEvaluationGraph(context),
                ],
              ),
              SizedBox(height: 100),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingMenu(controller: _floatingMenuController),
    );
  }

  Widget _createConsiderItemInfo(BuildContext context) {
    return Container(
      width: double.infinity,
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

  Widget _createEvaluationInfo(BuildContext context) {
    // 現在の評価を算出
    var reasons = widget.considerItemService.getReasons(widget.considerItem.id);
    var evaluationRate = widget.considerItemService.calculateEvaluationRate(
      reasons,
    );

    // 最終判断日の場合、A/Bの選択を表示する。
    var isFinalJude = widget.considerItemService.isFinalJude(
      widget.considerItem,
    );

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(5),
      decoration: _boxDecoration,
      child: Column(
        spacing: 5,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // 最終判断結果
          Visibility(
            visible: widget.considerItem.aOrB != 0,
            child: Column(
              children: [
                Text(
                  L10n.of(context)!.aOrb(widget.considerItem.aOrB),
                  style: TextStyle(
                    fontSize: 28,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
                Divider(),
              ],
            ),
          ),
          // 最終判断選択
          Visibility(visible: isFinalJude, child: _createFinalJudge(context)),
          Text(
            L10n.of(context)!.view_consider_item_evaluation_rate_title,
            style: TextStyle(
              fontSize: 18,
              color: Theme.of(context).colorScheme.onPrimaryContainer,
            ),
          ),
          Text(
            'A  ${100 - evaluationRate}%',
            style: TextStyle(fontSize: 30, color: Colors.green),
          ),
          Text(
            'B  $evaluationRate%',
            style: TextStyle(fontSize: 30, color: Colors.blue),
          ),
          Divider(),
          // 評価頻度と最終判断日
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(L10n.of(context)!.add_item_evaluation_frequency_title),
              Text(' : ${widget.considerItem.evaluationFrequency} '),
              Text(L10n.of(context)!.add_item_evaluation_frequency_suffix),
            ],
          ),
          Text(
            L10n.of(context)!.deadline_date(
              StringUtils.getDateText(context, widget.considerItem.deadlineDt),
            ),
          ),
        ],
      ),
    );
  }

  Widget _createFinalJudge(BuildContext context) {
    var buyOrNotSelectionTexts = L10n.of(context)!.aOrbSelection.split('/');
    var buyOrNotSelection = [false, false];
    if (_aOrb != 0) {
      buyOrNotSelection[_aOrb - 1] = true;
    }

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.inversePrimary,
        borderRadius: BorderRadius.circular(10),
      ),
      padding: EdgeInsets.all(10),
      child: Column(
        spacing: 5,
        children: [
          Text(
            L10n.of(context)!.aOrbTitle,
            style: TextStyle(
              fontSize: 20,
              color: Theme.of(context).colorScheme.onPrimaryContainer,
            ),
          ),
          Container(
            color: Theme.of(context).colorScheme.surfaceContainerHigh,
            child: _didDecision
                ? Text(
                    L10n.of(context)!.aOrb(_aOrb),
                    style: TextStyle(
                      fontSize: 22,
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                    ),
                  )
                : ToggleButtons(
                    constraints: BoxConstraints(minWidth: 150, minHeight: 45),
                    fillColor: Theme.of(context).colorScheme.tertiaryContainer,
                    isSelected: buyOrNotSelection,
                    onPressed: (index) {
                      setState(() {
                        _aOrb = index + 1;
                      });
                    },
                    children: [
                      Text(
                        buyOrNotSelectionTexts[0],
                        style: TextStyle(fontSize: 20),
                      ),
                      Text(
                        buyOrNotSelectionTexts[1],
                        style: TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
          ),
          Text(
            _didDecision
                // 最終判断直後に表示するねぎらいメッセージ
                ? L10n.of(context)!.decision_message(Random().nextInt(3))
                // 決定時の補足メッセージ
                : L10n.of(context)!.aOrbSubTitle,
            style: TextStyle(fontSize: 16),
          ),
          Visibility(
            visible: !_didDecision,
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: _aOrb == 0
                    ? Colors.grey[300]
                    : Theme.of(context).colorScheme.tertiaryContainer,
              ),
              onPressed: _aOrb == 0
                  ? null
                  : () async {
                      // ConsiderItemの最終判断結果を更新
                      await widget.considerItemService.saveConsiderItem(
                        widget.considerItem,
                        aOrB: _aOrb,
                      );
                      setState(() {
                        _didDecision = true;
                      });
                    },
              child: Text(L10n.of(context)!.decision),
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
      children.add(
        Container(
          padding: EdgeInsets.only(top: 5),
          child: Column(
            spacing: 5,
            children: [
              Text(reason.title, style: TextStyle(fontSize: 20)),
              Align(
                alignment: AlignmentGeometry.centerRight,
                child: Padding(
                  padding: EdgeInsetsGeometry.only(right: 20),
                  child: Text(' ${evaluationTexts[reason.evaluation - 1]}'),
                ),
              ),
              Divider(),
            ],
          ),
        ),
      );
    }

    return InkWell(
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.only(left: 5, top: 10, right: 5, bottom: 5),
        decoration: _boxDecoration,
        child: Column(
          spacing: 5,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              L10n.of(context)!.view_consider_reason_title,
              style: TextStyle(fontSize: 14),
            ),
            Container(
              margin: EdgeInsets.all(10),
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                border: BoxBorder.all(color: Colors.grey[600]!, width: 0.5),
              ),
              child: Column(children: children),
            ),
          ],
        ),
      ),
      onTap: () {
        setState(() {
          _visibleGraph = !_visibleGraph;
        });
      },
    );
  }

  Widget _createEvaluationGraph(BuildContext context) {
    if (_evaluationRateSpotsA.isEmpty || !_visibleGraph) {
      return Container();
    }
    return InkWell(
      child: Container(
        color: Theme.of(context).colorScheme.inversePrimary.withAlpha(220),
        alignment: Alignment.center,
        margin: EdgeInsets.only(top: 20),
        padding: EdgeInsets.only(left: 5, top: 5, right: 30, bottom: 5),
        child: Container(
          alignment: Alignment.center,
          width: WindowSize.screenWidth! * 0.9,
          height: 300,
          child: LineChart(
            LineChartData(
              lineBarsData: [
                LineChartBarData(
                  spots: _evaluationRateSpotsA,
                  isCurved: true,
                  color: Colors.green,
                ),
                LineChartBarData(
                  spots: _evaluationRateSpotsB,
                  isCurved: true,
                  color: Colors.blue,
                ),
              ],
              titlesData: FlTitlesData(
                topTitles: AxisTitles(
                  axisNameWidget: Text(L10n.of(context)!.evaluation_transition),
                  axisNameSize: 35.0,
                ),
                rightTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    interval: 1,
                    getTitlesWidget: (value, meta) {
                      var date = _evaluationRateDates[value.toInt()];
                      return Transform.rotate(
                        angle: 120,
                        child: Padding(
                          padding: EdgeInsetsGeometry.only(left: 15),
                          child: Text(
                            StringUtils.getMDDateText(context, date),
                            style: TextStyle(fontSize: 12),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              maxY: 100,
              minY: 0,
              lineTouchData: LineTouchData(
                enabled: true, // タッチイベントを有効にする
                handleBuiltInTouches: false,
                touchCallback: (event, touchResponse) {
                  if (event is FlTapUpEvent) {
                    setState(() {
                      _visibleGraph = !_visibleGraph;
                    });
                  }
                },
              ),
            ),
          ),
        ),
      ),

      onTap: () {
        setState(() {
          _visibleGraph = !_visibleGraph;
        });
      },
    );
  }

  List<FloatingMenuItem> _createMenus() {
    return [
      // ヒント表示
      FloatingMenuItem('hint', Icons.help_outline, (context, item) async {
        final hintBaseUrl = L10n.of(context)!.item_hint_url;

        showHint(
          context,
          hintBaseUrl,
          ["hint_item_001.gif", "hint_item_002.gif", "hint_item_003.gif"],
          (href) async {
            setState(() {});
          },
        );
      }),
    ];
  }
}
