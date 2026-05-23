part of 'app_database.dart';

class ConsiderReasons extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get considerItemId => integer()();
  DateTimeColumn get registerDt => dateTime()();
  IntColumn get sortNo => integer()();
  TextColumn get title => text().withLength(min: 1, max: 100)();
  IntColumn get evaluation => integer()();
}
