import 'package:hive_ce/hive.dart';
import 'package:rick_morty_app/data/models/rate_character_db_model.dart';
import 'package:rick_morty_app/domain/entities/rate_entity.dart';

part 'rate_db_model.g.dart';

@HiveType(typeId: 3)
class RateDbModel {
  @HiveField(0)
  final int? idCharacter;
  
  @HiveField(1)
  final int? rating;
  
  @HiveField(2)
  final String? review;
  
  @HiveField(3)
  final RateCharacterDbModel? character;

  const RateDbModel({
    this.idCharacter,
    this.rating,
    this.review,
    this.character,
  });
  
  RateEntity toEntity() => RateEntity(
    characterId: idCharacter,
    rating: rating,
    review: review,
    character: character?.toEntity(),
  );
  
  factory fromEntity(RateEntity entity) => RateDbModel(
    idCharacter: entity.characterId,
    rating: entity.rating,
    review: entity.review,
    character: entity.character != null ? RateCharacterDbModel.fromEntity(entity.character!) : null,
  );
}