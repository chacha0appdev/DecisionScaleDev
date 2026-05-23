part of 'app_database.dart';

class ConsiderItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get sortNo => integer()();
  TextColumn get title => text().withLength(min: 1, max: 60)();
  TextColumn get decisionA => text().withLength(min: 1, max: 60)();
  TextColumn get decisionB => text().withLength(min: 1, max: 60)();
  IntColumn get aOrB => integer().withDefault(Constant(0))();
  DateTimeColumn get startDt => dateTime()();
  DateTimeColumn get deadlineDt => dateTime()();
  IntColumn get evaluationFrequency => integer()();
}
