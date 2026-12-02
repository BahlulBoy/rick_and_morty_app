import 'dart:convert';
import 'dart:developer';

import 'package:rick_morty_app/core/exception/exception.dart';
import 'package:rick_morty_app/domain/entities/location_entity.dart';

import '../../core/api/api_client.dart';
import '../../domain/entities/rate_entity.dart';

class RateRemoteDataSource {
  static final RateRemoteDataSource _instance = RateRemoteDataSource._internal();

  RateRemoteDataSource._internal();

  factory RateRemoteDataSource() {
    return _instance;
  }

  final client = ApiClient();

  Future<RateEntity> postRate({
    int? id,
    String? name,
    String? species,
    LocationEntity? origin,
    String? image,
    int? rating,
    String? review,
  }) async {
    var response = await client.post(
      "",
      body: {
        "characterId": id,
        "rating": rating,
        "review": review,
        "character": {
          "id": id,
          "name": name,
          "species": species,
          "image": image,
          "origin": {
            "name": origin?.name,
            "url": origin?.url,
          }
        },
      },
    );

    if (response.statusCode < 300) {
      var body = jsonDecode(response.body);

      return RateEntity.fromJson(body);
    } else {
      throw ApiException();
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
    var response = await client.put(
      "/$id",
      body: {
        "characterId": id,
        "rating": rating,
        "review": review,
        "character": {
          "id": id,
          "name": name,
          "species": species,
          "image": image,
          "origin": {
            "name": origin?.name,
            "url": origin?.url,
          }
        },
      },
    );

    if (response.statusCode < 300) {
      var body = jsonDecode(response.body);

      return RateEntity.fromJson(body);
    } else {
      throw ApiException();
    }
  }

  Future<void> deleteRate({int? id}) async {
    var response = await client.delete('/$id');

    if (response.statusCode >= 300) {
      throw ApiException();
    }
  }
}