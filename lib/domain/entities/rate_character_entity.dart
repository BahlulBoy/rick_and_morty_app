import 'package:rick_morty_app/domain/entities/character_entity.dart';

import 'location_entity.dart';

class RateCharacterEntity {
  final int? id;
  final String? name;
  final LocationEntity? origin;
  final String? species;
  final String? image;

  const RateCharacterEntity({
    this.id,
    this.name,
    this.origin,
    this.species,
    this.image,
  });

  factory fromJson(Map json) => RateCharacterEntity(
    id: json['id'],
    name: json['name'],
    origin: json['origin'] is Map
      ? LocationEntity.fromJson(json['origin'])
      : null,
    species: json['species'],
    image: json['image'],
  );

  CharacterEntity toCharacterEntity() => CharacterEntity(
    id: id,
    name: name,
    origin: origin,
    species: species,
    image: image,
  );
}