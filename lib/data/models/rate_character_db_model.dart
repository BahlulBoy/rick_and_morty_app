import 'package:hive_ce/hive.dart';
import 'package:rick_morty_app/data/models/location_db_model.dart';
import 'package:rick_morty_app/domain/entities/rate_character_entity.dart';

part 'rate_character_db_model.g.dart';

@HiveType(typeId: 1)
class RateCharacterDbModel {
  @HiveField(0)
  final int? id;

  @HiveField(1)
  final String? name;

  @HiveField(2)
  final LocationDbModel? origin;

  @HiveField(3)
  final String? species;

  @HiveField(4)
  final String? image;

  const RateCharacterDbModel({
    this.id,
    this.name,
    this.origin,
    this.species,
    this.image,
  });

  RateCharacterEntity toEntity() => RateCharacterEntity(
    id: id,
    name: name,
    origin: origin?.toEntity(),
    species: species,
    image: image,
  );

  factory fromEntity(RateCharacterEntity entity) => RateCharacterDbModel(
    id: entity.id,
    name: entity.name,
    origin: (entity.origin != null) ? LocationDbModel.fromEntity(entity.origin!) : null,
    species: entity.species,
    image: entity.image,
  );
}