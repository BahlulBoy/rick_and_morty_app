import 'package:rick_morty_app/data/datasources/character_remote_data_source.dart';
import 'package:rick_morty_app/domain/entities/character_entity.dart';

import '../../data/models/list_character_response_model.dart';

class CharacterRepository {
  CharacterRepository();

  final CharacterRemoteDataSource dataSource = CharacterRemoteDataSource();

  Future<ListCharacterResponseModel> getList({int? pages, String? search})
    => dataSource.getListCharacters(pages: pages, search: search);

  Future<CharacterEntity?> getDetail({required String id})
    => dataSource.getDetailCharacter(id);
}