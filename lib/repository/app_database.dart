import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

part 'gen/app_database.g.dart';
part 'consider_items.dart';
part 'consider_reasons.dart';

@DriftDatabase(tables: [ConsiderItems, ConsiderReasons])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  /// スキーマバージョン
  @override
  int get schemaVersion => 1;

  // ConsiderItemレコード操作
  Future<List<ConsiderItem>> getAllConsiderItems() =>
      (select(considerItems)..orderBy([
            (tbl) =>
                OrderingTerm(expression: tbl.sortNo, mode: OrderingMode.asc),
          ]))
          .get(); // 全レコード取得
  Future<ConsiderItem> insertConsiderItem(
    ConsiderItemsCompanion considerItem,
  ) async {
    // レコードの挿入
    var rowId = await into(considerItems).insert(considerItem);
    return await (select(
      considerItems,
    )..where((tbl) => tbl.rowId.equals(rowId))).getSingle();
  }

  Future updateConsiderItem(ConsiderItem considerItem) =>
      update(considerItems).replace(considerItem); // レコードの更新
  Future deleteConsiderItem(int id) => (delete(
    considerItems,
  )..where((tbl) => tbl.id.equals(id))).go(); // レコードの削除
  Future deleteAllConsiderItems() => delete(considerItems).go(); // レコードの全削除

  // ConsiderReasonレコード操作
  /// 指定のConsiderItemに紐づく登録日が最新のConsiderReasonを取得する。
  Future<List<ConsiderReason>> getAllConsiderReasons(int considerItemId) async {
    // 指定のConsiderItemに紐づくConsiderReasonのレコードのうち、登録日が最新のものを一つ取得
    var latestRecord =
        await (select(considerReasons)
              ..where((tbl) => tbl.considerItemId.equals(considerItemId))
              ..orderBy([
                (tbl) => OrderingTerm(
                  expression: tbl.registerDt,
                  mode: OrderingMode.desc,
                ),
              ])
              ..limit(1))
            .getSingle();
    // 上記で取得した登録日の全レコードを取得
    return await (select(considerReasons)
          ..where(
            (tbl) =>
                tbl.considerItemId.equals(considerItemId) &
                tbl.registerDt.equals(latestRecord.registerDt),
          )
          ..orderBy([
            (tbl) => OrderingTerm(
              expression: tbl.registerDt,
              mode: OrderingMode.desc,
            ),
          ]))
        .get();
  }

  /// 指定のConsiderItemに紐づくConsiderReasonを登録日毎に取得する。
  Future<Map<DateTime, List<ConsiderReason>>>
  getAllConsiderReasonsPerRegisterDt(int considerItemId) async {
    var reasons =
        await (select(considerReasons)
              ..where((tbl) => tbl.considerItemId.equals(considerItemId))
              ..orderBy([
                (tbl) => OrderingTerm(
                  expression: tbl.registerDt,
                  mode: OrderingMode.asc,
                ),
              ]))
            .get();

    var reasonMap = <DateTime, List<ConsiderReason>>{};
    for (var reason in reasons) {
      if (!reasonMap.containsKey(reason.registerDt)) {
        reasonMap[reason.registerDt] = <ConsiderReason>[];
      }
      reasonMap[reason.registerDt]!.add(reason);
    }

    return reasonMap;
  }

  Future<ConsiderReason> insertConsiderReason(
    ConsiderReasonsCompanion considerReason,
  ) async {
    // レコードの挿入
    var rowId = await into(considerReasons).insert(considerReason);
    return await (select(
      considerReasons,
    )..where((tbl) => tbl.rowId.equals(rowId))).getSingle();
  }

  Future updateConsiderReason(ConsiderReason considerReason) =>
      update(considerReasons).replace(considerReason); // レコードの更新
  Future deleteConsiderReason(int id) => (delete(
    considerReasons,
  )..where((tbl) => tbl.id.equals(id))).go(); // レコードの削除
  Future deleteAllConsiderReasonsOfConsiderItem(int considerItemId) => (delete(
    considerReasons,
  )..where((tbl) => tbl.considerItemId.equals(considerItemId))).go(); // レコードの削除
  Future deleteAllConsiderReasons() => delete(considerReasons).go(); // レコードの全削除
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'app_db.sqlite'));
    return NativeDatabase(file);
  });
}
