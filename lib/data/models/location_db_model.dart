import 'package:hive_ce/hive.dart';

import '../../domain/entities/location_entity.dart';

part 'location_db_model.g.dart';

@HiveType(typeId: 0)
class LocationDbModel {
  @HiveField(0)
  final String? name;
  
  @HiveField(1)
  final String? url;
  
  const LocationDbModel({
    this.name,
    this.url,
  });

  LocationEntity toEntity() => LocationEntity(
    name: name,
    url: url,
  );

  factory fromEntity(LocationEntity entity) => LocationDbModel(
    name: entity.name,
    url: entity.url,
  );
}