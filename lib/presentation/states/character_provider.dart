import 'package:flutter/foundation.dart';
import 'package:rick_morty_app/core/utils/enums.dart';
import 'package:rick_morty_app/domain/repositories/character_repository.dart';

import 'character_state.dart';

class CharacterProvider extends ChangeNotifier {
  CharacterProvider(this.repository);

  final CharacterRepository repository;

  ListCharacterState _listState = ListCharacterState(
    status: StateStatus.initial,
  );
  ListCharacterState get listState => _listState;

  DetailCharacterState _detailState = DetailCharacterState(
    status: StateStatus.initial,
  );
  DetailCharacterState get detailState => _detailState;

  void fetchListCharacter({
    String? search,
    bool isRefresh = false,
    bool loadMore = false,
  }) async {
    try {
      if (!isRefresh) {
        if (listState.status == StateStatus.loading) {
          return;
        }
      }

      _listState = (isRefresh) ? ListCharacterState(
        search: search,
        status: StateStatus.loading,
      ) : listState.copyWith(
        status: StateStatus.loading,
      );
      notifyListeners();

      var result = await repository.getList(
        search: listState.search,
        pages: (listState.page ?? 1) + (loadMore ? 1 : 0),
      );

      _listState = listState.copyWith(
        status: StateStatus.success,
        page: (listState.page ?? 0) + 1,
        hasMore: result.info?.next != null,
        data: [...listState.data, ...(result.listCharacter ?? [])],
      );
    } catch (e) {
      _listState = listState.copyWith(
        status: StateStatus.failed,
      );
    } finally {
      notifyListeners();
    }
  }

  void fetchDetailCharacter({
    required String id,
  }) async {
    try {
      _detailState = DetailCharacterState(
        status: StateStatus.loading,
      );
      notifyListeners();

      var result = await repository.getDetail(id: id);

      _detailState = detailState.copyWith(
        status: StateStatus.success,
        data: result,
        id: id,
      );
    } catch (e) {
      _detailState = detailState.copyWith(
        status: StateStatus.failed,
      );
    } finally {
      notifyListeners();
    }
  }
}