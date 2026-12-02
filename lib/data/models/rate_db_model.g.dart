// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rate_db_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class RateDbModelAdapter extends TypeAdapter<RateDbModel> {
  @override
  final typeId = 3;

  @override
  RateDbModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return RateDbModel(
      idCharacter: (fields[0] as num?)?.toInt(),
      rating: (fields[1] as num?)?.toInt(),
      review: fields[2] as String?,
      character: fields[3] as RateCharacterDbModel?,
    );
  }

  @override
  void write(BinaryWriter writer, RateDbModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.idCharacter)
      ..writeByte(1)
      ..write(obj.rating)
      ..writeByte(2)
      ..write(obj.review)
      ..writeByte(3)
      ..write(obj.character);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RateDbModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
