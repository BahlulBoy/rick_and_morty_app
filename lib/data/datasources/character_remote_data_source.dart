import 'dart:convert';

import 'package:rick_morty_app/core/api/api_client.dart';
import 'package:rick_morty_app/core/exception/exception.dart';
import 'package:rick_morty_app/data/models/list_character_response_model.dart';
import 'package:rick_morty_app/domain/entities/info_entity.dart';

import '../../domain/entities/character_entity.dart';

class CharacterRemoteDataSource {
  static final CharacterRemoteDataSource _instance = CharacterRemoteDataSource._internal();

  CharacterRemoteDataSource._internal();

  factory CharacterRemoteDataSource() {
    return _instance;
  }

  final client = ApiClient();

  Future<ListCharacterResponseModel> getListCharacters({
    int? pages,
    String? search,
  }) async {
    var response = await client.get('/character', params: {
      if (pages != null && pages > 0) "page": "$pages",
      if (search != null && search.trim().isNotEmpty) "name": search,
    });

    if (response.statusCode < 300) {
      var body = jsonDecode(response.body);

      return ListCharacterResponseModel.fromJson(body);
    } else if (response.statusCode == 404) {
      return ListCharacterResponseModel(
        info: InfoEntity(
          pages: 0,
          prev: null,
          next: null,
          count: 0,
        ),
        listCharacter: [],
      );
    } else {
      throw ApiException(statusCode: response.statusCode);
    }
  }

  Future<CharacterEntity?> getDetailCharacter(String id) async {
    var response = await client.get("/character/$id");

    if (response.statusCode < 300) {
      var body = jsonDecode(response.body);

      return CharacterEntity.fromJson(body);
    } else if (response.statusCode == 404) {
      return null;
    } else {
      throw ApiException(statusCode: response.statusCode);
    }
  }
}