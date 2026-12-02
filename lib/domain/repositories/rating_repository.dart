import 'package:rick_morty_app/data/datasources/rate_local_data_source.dart';
import 'package:rick_morty_app/data/datasources/rate_remote_data_source.dart';

import '../entities/location_entity.dart';
import '../entities/rate_entity.dart';

class RateRepository {
  RateRepository();

  final RateRemoteDataSource dataSource = RateRemoteDataSource();
  final RateLocalDataSource localDataSource = RateLocalDataSource();

  RateEntity? getSingleRate({required String id}) {
    var result = localDataSource.getSingleRateModel(id);

    return result?.toEntity();
  }

  List<RateEntity> getListRateModel() {
    var result = localDataSource.getListRateModel();

    return List.from(result.map((e) => e.toEntity()));
  }

  Future<RateEntity> postRate({
    int? id,
    String? name,
    String? species,
    LocationEntity? origin,
    String? image,
    int? rating,
    String? review,
  }) async {
    try {
      var result = await dataSource.postRate(
        id: id,
        name: name,
        species: species,
        origin: origin,
        image: image,
        rating: rating,
        review: review,
      );

      await localDataSource.saveRateModel(result);

      return result;
    } catch (e) {
      rethrow;
    }
  }

  Future<RateEntity> updateRate({
    int? id,
    String? name,
    String? species,
    LocationEntity? origin,
    String? image,
    int? rating,
    String? review,
  }) async {
    try {
      var result = await dataSource.updateRate(
        id: id,
        name: name,
        species: species,
        origin: origin,
        image: image,
        rating: rating,
        review: review,
      );

      await localDataSource.saveRateModel(result);

      return result;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteRate({
    required int id,
  }) async {
    try {
      await dataSource.deleteRate(id: id);

      await localDataSource.deleteRateModel("$id");
    } catch (e) {
      rethrow;
    }
  }
}