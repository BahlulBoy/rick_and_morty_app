import 'package:rick_morty_app/core/utils/enums.dart';

import '../../domain/entities/rate_entity.dart';

class PostRateState {
  const PostRateState({
    this.id,
    this.status = StateStatus.initial,
    this.data,
    this.error,
  });

  final int? id;
  final StateStatus status;
  final RateEntity? data;
  final Exception? error;

  PostRateState copyWith({
    int? id,
    StateStatus? status,
    RateEntity? data,
    Exception? error,
  }) => PostRateState(
    id: id ?? this.id,
    status: status ?? this.status,
    data: data ?? this.data,
    error: error,
  );
}

class UpdateRateState {
  const UpdateRateState({
    this.id,
    this.status = StateStatus.initial,
    this.data,
    this.error,
  });

  final int? id;
  final StateStatus status;
  final RateEntity? data;
  final Exception? error;

  UpdateRateState copyWith({
    int? id,
    StateStatus? status,
    RateEntity? data,
    Exception? error,
  }) => UpdateRateState(
    id: id ?? this.id,
    status: status ?? this.status,
    data: data ?? this.data,
    error: error,
  );
}

class SingleRateState {
  const SingleRateState({
    this.id,
    this.status = StateStatus.initial,
    this.data,
    this.error,
  });

  final int? id;
  final StateStatus status;
  final RateEntity? data;
  final Exception? error;

  SingleRateState copyWith({
    int? id,
    StateStatus? status,
    RateEntity? data,
    Exception? error,
  }) => SingleRateState(
    id: id ?? this.id,
    status: status ?? this.status,
    data: data ?? this.data,
    error: error,
  );
}

class ListRateState {
  final StateStatus status;
  final List<RateEntity>? data;

  const ListRateState({
    this.status = StateStatus.initial,
    this.data,
  });

  ListRateState copyWith({
    StateStatus? status,
    List<RateEntity>? data,
  }) => ListRateState(
    status: status ?? this.status,
    data: data ?? this.data,
  );
}

class DeleteRateState {
  final StateStatus status;
  final int? id;

  const DeleteRateState({
    this.status = StateStatus.initial,
    this.id,
  });

  DeleteRateState copyWith({
    StateStatus? status,
    int? id,
  }) => DeleteRateState(
    status: status ?? this.status,
    id: id ?? this.id,
  );
}