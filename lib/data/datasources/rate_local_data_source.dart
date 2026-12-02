import 'package:hive_ce/hive.dart';
import 'package:rick_morty_app/data/models/rate_db_model.dart';
import 'package:rick_morty_app/domain/entities/rate_entity.dart';

class RateLocalDataSource {
  static final RateLocalDataSource _instance = RateLocalDataSource._internal();

  RateLocalDataSource._internal();

  factory RateLocalDataSource() {
    return _instance;
  }

  Future<RateDbModel> saveRateModel(RateEntity entity) async {
    var box = Hive.box<RateDbModel>("rating");

    final model = RateDbModel.fromEntity(entity);
    await box.put("${entity.characterId}", model);

    return model;
  }

  RateDbModel? getSingleRateModel(String id) {
    var box = Hive.box<RateDbModel>("rating");

    return box.get(id);
  }

  List<RateDbModel> getListRateModel() {
    var box = Hive.box<RateDbModel>("rating");

    return box.values.toList();
  }

  Future<void> deleteRateModel(String id) async {
    var box = Hive.box<RateDbModel>("rating");

    await box.delete(id);
  }
}