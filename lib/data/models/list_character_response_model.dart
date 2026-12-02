import '../../domain/entities/character_entity.dart';
import '../../domain/entities/info_entity.dart';

class ListCharacterResponseModel {
  final InfoEntity? info;
  final List<CharacterEntity>? listCharacter;

  const ListCharacterResponseModel({
    this.info,
    this.listCharacter,
  });

  factory fromJson(Map json) => ListCharacterResponseModel(
    info: json['info'] != null
        ? InfoEntity.fromJson(json['info'])
        : null,
    listCharacter: json['results'] is List
        ? List<CharacterEntity>.from((json['results'] as List).map((e) => CharacterEntity.fromJson(e)))
        : null
  );
}