import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';


enum CardStage { newCard, waitingFirstReview, regular }

enum ReviewButton { again, hard, good, easy }

class Languages extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get code => text()(); 
  TextColumn get name => text()();
  IntColumn get dailyNewLimit => integer().withDefault(const Constant(10))();
}


class FlashCards extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get languageId => integer().references(Languages, #id)();

  
  TextColumn get word => text()();
  TextColumn get translation => text()();
  TextColumn get examples => text()();
  TextColumn get clozeSentence => text().nullable()();
  TextColumn get transcription => text().nullable()();
  TextColumn get usageNote => text().nullable()();
  TextColumn get audioPath => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  TextColumn get createdLocalDate => text()(); // 

  
  IntColumn get stage => intEnum<CardStage>().withDefault(const Constant(0))();
  IntColumn get intervalDays => integer().withDefault(const Constant(0))();
  RealColumn get ease => real().withDefault(const Constant(2.5))();
  DateTimeColumn get dueAt => dateTime().nullable()();
  TextColumn get dueDate => text().nullable()(); 
}


@DriftDatabase(tables: [Languages, FlashCards])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
      : super(executor ?? driftDatabase(name: 'flashcards'));

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );
}