import 'package:rick_morty_app/domain/entities/rate_character_entity.dart';

class RateEntity {
  final int? characterId;
  final int? rating;
  final String? review;
  final RateCharacterEntity? character;

  const RateEntity({
    this.characterId,
    this.rating,
    this.review,
    this.character,
  });

  factory fromJson(Map json) => RateEntity(
    characterId: json['characterId'],
    rating: json['rating'],
    review: json['review'],
    character: json['character'] is Map
      ? RateCharacterEntity.fromJson(json['character'])
      : null,
  );
}