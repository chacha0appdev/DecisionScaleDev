import 'package:decision_scale/repository/app_database.dart';
import 'package:decision_scale/repository/preference_util.dart';
import 'package:decision_scale/screen/item/add_consider_item_screen.dart';
import 'package:decision_scale/service/notification_service.dart';
import 'package:drift/drift.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

class ConsiderItemService {
  static const considerItemMaxNum = 100;
  static const considerReasonMinNum = 3;
  static const considerReasonMaxNum = 5;

  final _notificationService = NotificationService();

  final AppDatabase database;
  List<ConsiderItem> considerItemList = [];
  var reasonMap = <int, List<ConsiderReason>>{};
  late String appDocPath;

  ConsiderItemService({required this.database});

  /// 初期化処理
  Future<void> init() async {
    appDocPath = (await getApplicationDocumentsDirectory()).path;
    considerItemList = await database.getAllConsiderItems();
    reasonMap.clear();
    for (var item in considerItemList) {
      reasonMap[item.id] = await database.getAllConsiderReasons(item.id);
    }
  }

  /// 通知の初期化
  Future<void> initNotification(BuildContext context) async {
    await _notificationService.init(context);
  }

  /// ConsiderItemに紐づくConsiderReasonを全て取得。
  List<ConsiderReason> getReasons(int considerItemId) {
    return reasonMap[considerItemId]!;
  }

  /// ConsiderItemに紐づくConsiderReasonを登録日毎に全て取得。
  Future<Map<DateTime, List<ConsiderReason>>> getReasonMap(
    int considerItemId,
  ) async {
    return await database.getAllConsiderReasonsPerRegisterDt(considerItemId);
  }

  /// ConsiderItem／ConsiderReasonを新規登録。
  Future<ConsiderItem> registerConsiderItem(
    AddConsiderItemEntity entity,
  ) async {
    var nowDateValue = Value(DateTime.now());
    // ConsiderItemの登録
    var newItem = await database.insertConsiderItem(
      ConsiderItemsCompanion(
        sortNo: Value(considerItemList.length + 1),
        title: Value(entity.title),
        decisionA: Value(entity.decisionA),
        decisionB: Value(entity.decisionB),
        aOrB: Value(0),
        startDt: nowDateValue,
        deadlineDt: Value(entity.deadlineDt),
        evaluationFrequency: Value(entity.evaluationFrequency),
      ),
    );

    // ConsiderReasonの登録
    var sortNo = 1;
    for (var reason in entity.considerReasons) {
      await database.insertConsiderReason(
        ConsiderReasonsCompanion(
          considerItemId: Value(newItem.id),
          registerDt: nowDateValue,
          sortNo: Value(sortNo++),
          title: Value(reason),
          evaluation: Value(3),
        ),
      );
    }

    // サービス初期化
    await init();

    return newItem;
  }

  /// ConsiderReasonの評価結果を登録
  Future<void> registerConsiderReason(
    Map<ConsiderReason, int> reasonMap, {
    DateTime? registerDt,
  }) async {
    var registerDtValue = Value(registerDt ?? DateTime.now());
    // ConsiderReasonの登録
    for (var reason in reasonMap.keys) {
      await database.insertConsiderReason(
        ConsiderReasonsCompanion(
          considerItemId: Value(reason.considerItemId),
          registerDt: registerDtValue,
          sortNo: Value(reason.sortNo),
          title: Value(reason.title),
          evaluation: Value(reasonMap[reason]!),
        ),
      );
    }

    // 初期化
    await init();
  }

  /// ConsiderItemのソート順を更新。
  Future<void> saveConsiderItemSortNo(List<ConsiderItem> itemList) async {
    var sortNo = 1;
    for (var item in itemList) {
      await saveConsiderItem(item, sortNo: sortNo++);
    }
  }

  /// ConsiderItem更新。
  Future<void> saveConsiderItem(
    ConsiderItem item, {
    int? sortNo,
    int? aOrB,
    DateTime? deadlineDt,
  }) async {
    await database.updateConsiderItem(
      ConsiderItem(
        id: item.id,
        sortNo: sortNo ?? item.sortNo,
        title: item.title,
        decisionA: item.decisionA,
        decisionB: item.decisionB,
        aOrB: aOrB ?? item.aOrB,
        startDt: item.startDt,
        deadlineDt: deadlineDt ?? item.deadlineDt,
        evaluationFrequency: item.evaluationFrequency,
      ),
    );

    // 初期化
    await init();
  }

  /// ConsiderItem／ConsiderReasonを削除。
  Future<void> deleteConsiderItem(ConsiderItem item) async {
    await database.deleteConsiderItem(item.id);
    await database.deleteAllConsiderReasonsOfConsiderItem(item.id);

    // サービス初期化
    await init();
  }

  /// 推奨する評価頻度を返却する（締切日までに最低5回、評価ができる日数を返却する）。
  int getRecommendedEvaluationFrequency(DateTime deadlineDt) {
    var days = deadlineDt.difference(DateTime.now()).inDays;
    var result = (days / 5).toInt();
    if (result == 0) result = 1; // 最低1日
    return result;
  }

  /// 指定のConsiderItemの評価率を取得する。
  int calculateEvaluationRate(List<ConsiderReason> reasonList) {
    // 各理由毎の評価率の合計を取得
    var result =
        reasonList
            .map((reason) => reason.evaluation)
            .reduce((value, evaluation) => value + evaluation) -
        reasonList.length;

    // ConsiderItemの評価率を取得して返却
    return ((result / reasonList.length) / 4 * 100).toInt();
  }

  /// 次の評価日を取得する。
  DateTime getNextEvaluationDate(ConsiderItem item) {
    // 次の評価日を取得
    var tmpDate = DateTime(
      item.startDt.year,
      item.startDt.month,
      item.startDt.day,
    );
    while (tmpDate.compareTo(DateTime.now()) <= 0) {
      tmpDate = tmpDate.add(Duration(days: item.evaluationFrequency));
    }
    var nextEvaluationDate = tmpDate.add(
      Duration(days: -item.evaluationFrequency),
    );
    // 既に評価済みの場合は、さらに未来の評価日を取得
    var reasons = getReasons(item.id);
    var reasonDt = DateTime(
      reasons[0].registerDt.year,
      reasons[0].registerDt.month,
      reasons[0].registerDt.day,
    );
    if (nextEvaluationDate.compareTo(reasonDt) <= 0) {
      nextEvaluationDate = nextEvaluationDate.add(
        Duration(days: item.evaluationFrequency),
      );
    }

    return nextEvaluationDate;
  }

  /// 現在、評価時期であるか
  bool isEvaluationTime(ConsiderItem item, DateTime nextEvaluationDate) {
    return (item.aOrB == 0) &&
        (nextEvaluationDate.compareTo(item.deadlineDt) <= 0) &&
        (nextEvaluationDate.compareTo(DateTime.now()) <= 0);
  }

  // 現在、最終判断時期であるか
  bool isFinalJude(ConsiderItem item) {
    return (item.aOrB == 0) && (item.deadlineDt.compareTo(DateTime.now()) <= 0);
  }

  /// 通知を再構築
  Future<void> resetNotification() async {
    // 通知有効確認
    if (!PreferenceUtil.appInfo!.isNotification) {
      return;
    }
    // 通知許可
    if (!await _notificationService.requestPermissions()) {
      return;
    }

    // 通知を日付毎にまとめる
    var evaluationMap = <DateTime, int>{};
    var deadlineMap = <DateTime, int>{};
    for (var item in considerItemList) {
      // 評価中の物のみ通知設定を行う
      if (item.aOrB != 0) continue;
      // 次回評価時期を取得
      var nextEvaluationDate = getNextEvaluationDate(item);
      // 次回評価時期が最終判断日前なら評価日を記録
      if (nextEvaluationDate.compareTo(item.deadlineDt) <= 0) {
        if (evaluationMap[nextEvaluationDate] == null) {
          evaluationMap[nextEvaluationDate] = 0;
        }
        evaluationMap[nextEvaluationDate] =
            evaluationMap[nextEvaluationDate]! + 1;
      }
      // 最終判断日を記録
      if (deadlineMap[item.deadlineDt] == null) {
        deadlineMap[item.deadlineDt] = 0;
      }
      deadlineMap[item.deadlineDt] = deadlineMap[item.deadlineDt]! + 1;
    }

    // 通知を全キャンセル
    await _notificationService.cancelAllNotification();

    var notifyId = 1;
    // 評価日通知を設定
    for (var key in evaluationMap.keys) {
      await _notificationService.setEvaluationNotification(
        notifyId++,
        evaluationMap[key]!,
        key,
      );
    }

    // 最終判断日通知を設定
    for (var key in deadlineMap.keys) {
      await _notificationService.setFinalJudgeNotification(
        notifyId++,
        deadlineMap[key]!,
        key,
      );
    }
  }

  /// 通知の全キャンセル
  Future<void> cancelAllNotification() async {
    await _notificationService.cancelAllNotification();
  }
}
