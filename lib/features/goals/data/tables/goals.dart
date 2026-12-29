import 'package:drift/drift.dart';

@DataClassName('GoalRow')
class Goals extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get category => text()();
  TextColumn get trackingType => text()();
  // 0 marks rows written before the column existed; the migration backfills it.
  IntColumn get year => integer().withDefault(const Constant(0))();
  TextColumn get motivation => text().nullable()();
  DateTimeColumn get deadline => dateTime().nullable()();
  RealColumn get targetValue => real().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  BoolColumn get archived => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
