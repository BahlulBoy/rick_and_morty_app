import 'package:rick_morty_app/core/utils/enums.dart';

import '../../domain/entities/character_entity.dart';

class ListCharacterState {
  const ListCharacterState({
    this.status = StateStatus.initial,
    this.data = const [],
    this.search,
    this.page,
    this.hasMore = false,
  });

  final StateStatus status;
  final List<CharacterEntity> data;
  final String? search;
  final int? page;
  final bool? hasMore;

  ListCharacterState copyWith({
    StateStatus? status,
    List<CharacterEntity>? data,
    String? search,
    int? page,
    bool? hasMore,
  }) {
    return ListCharacterState(
      status: status ?? this.status,
      data: data ?? this.data,
      search: search ?? this.search,
      hasMore: hasMore ?? this.hasMore,
      page: page ?? this.page,
    );
  }
}

class DetailCharacterState {
  const DetailCharacterState({
    this.status = StateStatus.initial,
    this.id,
    this.data,
  });

  final StateStatus status;
  final String? id;
  final CharacterEntity? data;

  DetailCharacterState copyWith({
    StateStatus? status,
    String? id,
    CharacterEntity? data,
  }) => DetailCharacterState(
    status: status ?? this.status,
    id: id ?? this.id,
    data: data ?? this.data,
  );
}
