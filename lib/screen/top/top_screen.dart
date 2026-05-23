import 'package:decision_scale/l10n/gen/l10n.dart';
import 'package:decision_scale/repository/app_database.dart';
import 'package:decision_scale/repository/preference_util.dart';
import 'package:decision_scale/screen/dialog/app_setting_modal.dart';
import 'package:decision_scale/screen/dialog/evaluation_dialog.dart';
import 'package:decision_scale/screen/dialog/hint.dart';
import 'package:decision_scale/screen/dialog/ok_cancel_dialog.dart';
import 'package:decision_scale/screen/item/add_consider_item_screen.dart';
import 'package:decision_scale/screen/item/consider_item_view_screen.dart';
import 'package:decision_scale/screen/menu/floating_menu.dart';
import 'package:decision_scale/service/consider_item_service.dart';
import 'package:decision_scale/service/locales_service.dart';
import 'package:decision_scale/util/string_utils.dart';
import 'package:flutter/material.dart';

class TopScreen extends StatefulWidget {
  final AppDatabase database;
  final ConsiderItemService considerItemService;
  final LocalesService localeService;
  final Function() onReLoad;

  const TopScreen({
    super.key,
    required this.database,
    required this.considerItemService,
    required this.localeService,
    required this.onReLoad,
  });

  @override
  State<TopScreen> createState() => _TopState();
}

class _TopState extends State<TopScreen> with SingleTickerProviderStateMixin {
  final _floatingMenuController = FloatingMenuController();
  late TabController _tabController;

  @override
  void initState() {
    _tabController = TabController(initialIndex: 0, length: 2, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await widget.considerItemService.initNotification(context);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // フローティングメニュー設定
    _floatingMenuController.setMenu(this, _createMenus());

    var underEvaluationNum = widget.considerItemService.considerItemList
        .where((item) => item.aOrB == 0)
        .length;
    var completeEvaluationNum =
        widget.considerItemService.considerItemList.length - underEvaluationNum;

    return Scaffold(
      backgroundColor: PreferenceUtil.themeColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        title: TabBar(
          controller: _tabController,
          unselectedLabelColor: Colors.grey,
          tabs: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.event_available_outlined),
                Text('($underEvaluationNum)'),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.done_all_outlined),
                Text('($completeEvaluationNum)'),
              ],
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _createConsiderItemList(context, true),
          _createConsiderItemList(context, false),
        ],
      ),

      floatingActionButton: FloatingMenu(controller: _floatingMenuController),
    );
  }

  Widget _createConsiderItemList(BuildContext context, bool isUnderEvaluation) {
    var items = widget.considerItemService.considerItemList
        .where((item) => (item.aOrB == 0) == isUnderEvaluation)
        .toList();

    return ReorderableListView.builder(
      padding: EdgeInsets.only(bottom: 200),
      itemBuilder: (BuildContext context, int index) {
        return Dismissible(
          key: Key('item_${items[index].id.toString()}'),
          // スワイプ時の削除背景
          background: Container(
            alignment: AlignmentDirectional.centerEnd,
            padding: EdgeInsets.only(right: 10),
            margin: EdgeInsets.only(top: 5),
            color: Theme.of(context).colorScheme.error,
            child: Icon(
              Icons.delete,
              color: Theme.of(context).colorScheme.onError,
            ),
          ),
          direction: DismissDirection.endToStart,
          confirmDismiss: (direction) async {
            // 削除確認
            return await showOkCancelDialog(
              context,
              L10n.of(context)!.delete_consider_item_confirm,
            );
          },
          onDismissed: (direction) async {
            // ConsiderItem削除
            await widget.considerItemService.deleteConsiderItem(items[index]);
            // 通知の再設定
            await widget.considerItemService.resetNotification();
            setState(() {});
          },
          child: Padding(
            padding: EdgeInsetsGeometry.only(top: 5),
            child: _createItemCard(items[index]),
          ),
        );
      },
      itemCount: items.length,
      onReorder: (int oldIndex, int newIndex) async {
        if (oldIndex < newIndex) {
          newIndex -= 1;
        }
        final item = items.removeAt(oldIndex);
        items.insert(newIndex, item);

        // 項目のソート順保存
        await widget.considerItemService.saveConsiderItemSortNo(items);
      },
    );
  }

  /// リスト項目を作成。
  Widget _createItemCard(ConsiderItem item) {
    // 次の評価日を取得
    var nextEvaluationDate = widget.considerItemService.getNextEvaluationDate(
      item,
    );
    // 現在、評価時期であるか
    var isEvaluationTime = widget.considerItemService.isEvaluationTime(
      item,
      nextEvaluationDate,
    );
    // 現在、最終判断時期であるか
    var isFinalJude = widget.considerItemService.isFinalJude(item);

    // 現在の欲しい度合いを算出
    var reasons = widget.considerItemService.getReasons(item.id);
    var evaluationRate = widget.considerItemService.calculateEvaluationRate(
      reasons,
    );

    return ListTile(
      title: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              item.title,
              style: TextStyle(
                fontSize: 24,
                color: Theme.of(context).colorScheme.onPrimaryContainer,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
      ),
      subtitle: Padding(
        padding: EdgeInsetsGeometry.only(left: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Visibility(
              visible: item.aOrB == 0,
              child: Text(
                L10n.of(context)!.next_evaluation_date(
                  (!isEvaluationTime && isFinalJude)
                      ? '-'
                      : StringUtils.getDateText(context, nextEvaluationDate),
                ),
                style: TextStyle(
                  color: isEvaluationTime
                      ? Theme.of(context).colorScheme.onPrimaryContainer
                      : null,
                  fontWeight: isEvaluationTime ? FontWeight.bold : null,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            Visibility(
              visible: item.aOrB != 0,
              child: Text(
                L10n.of(context)!.aOrb(item.aOrB),
                style: TextStyle(overflow: TextOverflow.ellipsis),
              ),
            ),
            Text(
              L10n.of(context)!.deadline_date(
                StringUtils.getDateText(context, item.deadlineDt),
              ),
              style: TextStyle(
                color: isFinalJude
                    ? Theme.of(context).colorScheme.onPrimaryContainer
                    : null,
                fontWeight: isFinalJude ? FontWeight.bold : null,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
      tileColor: Theme.of(context).colorScheme.primaryContainer,
      // チェック項目編集
      trailing: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            'A: ${100 - evaluationRate}%',
            style: TextStyle(
              fontSize: 18,
              color: Theme.of(context).colorScheme.onPrimaryContainer,
            ),
          ),
          Text(
            'B: $evaluationRate%',
            style: TextStyle(
              fontSize: 18,
              color: Theme.of(context).colorScheme.onPrimaryContainer,
            ),
          ),
        ],
      ),
      onTap: () async {
        if (isEvaluationTime) {
          // 評価ダイアログを表示
          var result = await showEvaluationDialog(
            context,
            widget.considerItemService,
            item,
          );
          if (result ?? false) {
            // 次回評価時期の通知設定
            await widget.considerItemService.resetNotification();
          }
        } else {
          // ConsiderItemのView画面へ遷移
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ConsiderItemViewScreen(
                considerItemService: widget.considerItemService,
                considerItem: item,
              ),
            ),
          );
        }
        setState(() {});
      },
    );
  }

  List<FloatingMenuItem> _createMenus() {
    return [
      // ヒント表示
      FloatingMenuItem('hint', Icons.help_outline, (context, item) async {
        final hintBaseUrl = L10n.of(context)!.top_hint_url;

        showHint(
          context,
          hintBaseUrl,
          [
            "hint_top_001.gif",
            "hint_top_002.gif",
            "hint_top_003.gif",
            "hint_top_004.gif",
          ],
          (href) async {
            setState(() {});
          },
        );
      }),
      // アプリ設定
      FloatingMenuItem('setting', Icons.settings_outlined, (
        context,
        item,
      ) async {
        await showAppSettingModal(
          context: context,
          localeService: widget.localeService,
          considerItemService: widget.considerItemService,
          onChanged: widget.onReLoad,
        );
      }),
      // 新規の欲しい物を作成
      FloatingMenuItem('addConsiderItem', Icons.add_outlined, (
        context,
        item,
      ) async {
        if (widget.considerItemService.considerItemList.length >=
            ConsiderItemService.considerItemMaxNum) {
          // 欲しい物をこれ以上追加できない場合
          var snackBar = SnackBar(
            content: Text(L10n.of(context)!.consider_item_num_over_error),
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);

          return;
        }

        // 新規の欲しい物作成
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => AddConsiderItemScreen(
              database: widget.database,
              considerItemService: widget.considerItemService,
            ),
          ),
        );
        setState(() {});
      }),
      // テストデータ投入
      // FloatingMenuItem('test', Icons.bug_report, (context, item) async {
      //   await Test.test(context, widget.considerItemService);
      //   setState(() {});
      // }),
    ];
  }
}
