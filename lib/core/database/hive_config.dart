import 'package:hive_ce_flutter/adapters.dart';
import 'package:rick_morty_app/data/models/rate_db_model.dart';
import 'package:rick_morty_app/hive_registrar.g.dart';

class HiveConfig {
  static Future<void> initialize() async {
    await Hive.initFlutter();

    Hive.registerAdapters();

    await Hive.openBox<RateDbModel>("rating");
  }
}