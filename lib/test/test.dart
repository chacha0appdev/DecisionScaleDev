import 'dart:math';

import 'package:decision_scale/repository/app_database.dart';
import 'package:decision_scale/screen/item/add_consider_item_screen.dart';
import 'package:decision_scale/service/consider_item_service.dart';
import 'package:flutter/material.dart';

class Test {
  static Future<void> test(
    BuildContext context,
    ConsiderItemService service,
  ) async {
    await service.database.deleteAllConsiderItems();
    await service.database.deleteAllConsiderReasons();
    await service.init();

    // 1 つ目
    var startDt = _createDate(-5);
    var entity = AddConsiderItemEntity();
    entity.title = 'Whether to change jobs';
    entity.considerReasons = [
      'Want a higher salary',
      'Want to try new work',
      'Have good coworkers',
      'Current job feels stable',
      'Easy commute',
    ];

    entity.decisionA = 'Change jobs';
    entity.decisionB = 'Stay in current job';
    entity.deadlineDt = startDt.add(Duration(days: 30));
    entity.evaluationFrequency = 3;
    var newItem = await service.registerConsiderItem(entity);
    await _updateConsiderItemDate(service, newItem, startDt);
    var reasons = service.getReasons(newItem.id);
    for (var i = 1; i < 2; i++) {
      await _createRandomReasonMap(
        service,
        reasons,
        startDt.add(Duration(days: entity.evaluationFrequency * i)),
      );
    }

    // 2 つ目
    startDt = _createDate(-10);
    entity = AddConsiderItemEntity();
    entity.title = 'Whether to move';
    entity.considerReasons = [
      'Want a larger room',
      'Want a shorter commute',
      'Familiar with current area',
      'Moving costs money',
      'Nearby stores are convenient',
    ];
    entity.decisionA = 'Move to a new place';
    entity.decisionB = 'Stay in current home';

    entity.deadlineDt = startDt.add(Duration(days: 20));
    entity.evaluationFrequency = 3;
    newItem = await service.registerConsiderItem(entity);
    await _updateConsiderItemDate(service, newItem, startDt);
    reasons = service.getReasons(newItem.id);
    for (var i = 1; i < 3; i++) {
      await _createRandomReasonMap(
        service,
        reasons,
        startDt.add(Duration(days: entity.evaluationFrequency * i)),
      );
    }

    // 3 つ目
    startDt = _createDate(-60);
    entity = AddConsiderItemEntity();
    // entity.title = 'すごい長い商品名の商品であるところの商品の名前は５０文字にも';
    // entity.considerReasons = [
    //   'いいデザインだから',
    //   '人気のデザイナーの新作だから',
    //   '今度パーティーがあるから',
    //   '今持っていない種類だから',
    //   '友達が良いって言ってたから',
    // ];
    entity.title = 'Buy Pause App';
    entity.considerReasons = [
      'I want to reduce impulse buys.',
      'I want to build a habit of thinking before I buy.',
      'I like simple apps.',
    ];
    entity.decisionA = 'buy';
    entity.decisionB = 'not buy';
    entity.deadlineDt = startDt.add(Duration(days: 90));
    entity.evaluationFrequency = 5;
    newItem = await service.registerConsiderItem(entity);
    await _updateConsiderItemDate(service, newItem, startDt);
    reasons = service.getReasons(newItem.id);
    for (var i = 1; i < 12; i++) {
      await _createRandomReasonMap(
        service,
        reasons,
        startDt.add(Duration(days: entity.evaluationFrequency * i)),
      );
    }

    // 4 つ目
    startDt = _createDate(-32);
    entity = AddConsiderItemEntity();
    // entity.title = 'ゲームA';
    // entity.considerReasons = [
    //   '好きなゲームの新シリーズだから',
    //   '時間が余ってるから',
    //   'ゲーム雑誌の評価がかなり高くて満足度も高いから',
    //   '造り込みが凄いから',
    // ];
    entity.title = 'Fun games';
    entity.considerReasons = [
      'It’s a new series of my favorite game',
      'I have extra time',
      'Game magazines give it very high ratings',
      'The production quality is incredible',
    ];
    entity.decisionA = 'buy';
    entity.decisionB = 'not buy';
    entity.deadlineDt = startDt.add(Duration(days: 30));
    entity.evaluationFrequency = 3;
    newItem = await service.registerConsiderItem(entity);
    await _updateConsiderItemDate(service, newItem, startDt);
    reasons = service.getReasons(newItem.id);
    for (var i = 1; i < 11; i++) {
      await _createRandomReasonMap(
        service,
        reasons,
        startDt.add(Duration(days: entity.evaluationFrequency * i)),
      );
    }

    // 5 つ目
    startDt = _createDate(-29);
    entity = AddConsiderItemEntity();
    // entity.title = 'Exciting games';
    // entity.considerReasons = ['好きなゲームの新シリーズだから', '時間が余ってるから', '造り込みが凄いから'];
    entity.title = 'Exciting games';
    entity.considerReasons = [
      'It’s a new series of my favorite game',
      'I have extra time',
      'The production quality is incredible',
    ];
    entity.decisionA = 'buy';
    entity.decisionB = 'not buy';
    entity.deadlineDt = startDt.add(Duration(days: 30));
    entity.evaluationFrequency = 3;
    newItem = await service.registerConsiderItem(entity);
    await _updateConsiderItemDate(service, newItem, startDt);
    reasons = service.getReasons(newItem.id);
    for (var i = 1; i < 10; i++) {
      await _createRandomReasonMap(
        service,
        reasons,
        startDt.add(Duration(days: entity.evaluationFrequency * i)),
      );
    }

    // 済1 つ目
    startDt = _createDate(-80);
    entity = AddConsiderItemEntity();
    // entity.title = '電化製品B';
    // entity.considerReasons = ['最新だから', '掃除の時に便利だから', '届かなかった場所も綺麗になるから'];
    entity.title = 'Popular Robot Vacuum Cleaners';
    entity.considerReasons = [
      'It’s the latest model',
      'It’s convenient for cleaning',
      'It cleans hard-to-reach places too',
    ];
    entity.decisionA = 'buy';
    entity.decisionB = 'not buy';
    entity.deadlineDt = startDt.add(Duration(days: 60));
    entity.evaluationFrequency = 5;
    newItem = await service.registerConsiderItem(entity);
    await _updateConsiderItemDate(service, newItem, startDt);
    await service.saveConsiderItem(newItem, aOrB: 1);
    reasons = service.getReasons(newItem.id);
    for (var i = 1; i < 16; i++) {
      await _createRandomReasonMap(
        service,
        reasons,
        startDt.add(Duration(days: entity.evaluationFrequency * i)),
      );
    }

    // サービス初期化
    await service.init();

    await service.resetNotification();
  }

  static DateTime _createDate(int days) {
    var now = DateTime.now();
    return DateTime(now.year, now.month, now.day).add(Duration(days: days));
  }

  static Future<void> _updateConsiderItemDate(
    ConsiderItemService service,
    ConsiderItem item,
    DateTime startDt,
  ) async {
    var db = service.database;
    await db.updateConsiderItem(
      ConsiderItem(
        id: item.id,
        sortNo: item.sortNo,
        title: item.title,
        decisionA: item.decisionA,
        decisionB: item.decisionB,
        aOrB: item.aOrB,
        startDt: startDt,
        deadlineDt: item.deadlineDt,
        evaluationFrequency: item.evaluationFrequency,
      ),
    );
    var reasons = service.getReasons(item.id);
    for (var reason in reasons) {
      await db.updateConsiderReason(
        ConsiderReason(
          id: reason.id,
          considerItemId: reason.considerItemId,
          registerDt: startDt,
          sortNo: reason.sortNo,
          title: reason.title,
          evaluation: reason.evaluation,
        ),
      );
    }
  }

  static Future<void> _createRandomReasonMap(
    ConsiderItemService service,
    List<ConsiderReason> reasons,
    DateTime registerDt,
  ) async {
    var reasonMap = <ConsiderReason, int>{};
    var rand = Random();
    for (var reason in reasons) {
      reasonMap[reason] = rand.nextInt(5) + 1;
    }

    await service.registerConsiderReason(reasonMap, registerDt: registerDt);
  }
}
