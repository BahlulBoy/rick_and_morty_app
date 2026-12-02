
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:rick_morty_app/core/utils/enums.dart';
import 'package:rick_morty_app/domain/entities/rate_character_entity.dart';
import 'package:rick_morty_app/domain/repositories/rating_repository.dart';
import 'package:rick_morty_app/presentation/states/rate_state.dart';

class RateProvider extends ChangeNotifier{
  RateProvider(this.repository);

  final RateRepository repository;

  PostRateState _postRateState = PostRateState(
    status: StateStatus.initial,
  );
  PostRateState get postRateState => _postRateState;

  void postRate({
    RateCharacterEntity? rateCharacter,
    int? rating,
    String? review,
  }) async {
    try {
      _postRateState = PostRateState(
        id: rateCharacter?.id,
        status: StateStatus.loading,
      );
      notifyListeners();

      var result = await repository.postRate(
        id: rateCharacter?.id,
        name: rateCharacter?.name,
        species: rateCharacter?.species,
        image: rateCharacter?.image,
        origin: rateCharacter?.origin,
        review: review,
        rating: rating,
      );

      _postRateState = postRateState.copyWith(
        data: result,
        status: StateStatus.success,
      );
      _singleRateState = SingleRateState(
        id: rateCharacter?.id,
        status: StateStatus.success,
        data: result,
      );
      if (listRateState.status == StateStatus.success) {
        _listRateState = listRateState.copyWith(
          data: List.from([...(_listRateState.data ?? []), result]),
        );
      }
    } on Exception catch (e) {
      _postRateState = postRateState.copyWith(
        status: StateStatus.loading,
        error: e,
      );
    } catch (e) {
      _postRateState = _postRateState.copyWith(
        status: StateStatus.loading,
      );
    } finally {
      notifyListeners();
    }
  }

  UpdateRateState _updateRateState = UpdateRateState(
    status: StateStatus.initial,
  );
  UpdateRateState get updateRateState => _updateRateState;

  void updateRate({
    RateCharacterEntity? rateCharacter,
    int? rating,
    String? review,
  }) async {
    try {
      _updateRateState = UpdateRateState(
        id: rateCharacter?.id,
        status: StateStatus.loading,
      );
      notifyListeners();

      var result = await repository.updateRate(
        id: rateCharacter?.id,
        name: rateCharacter?.name,
        species: rateCharacter?.species,
        image: rateCharacter?.image,
        origin: rateCharacter?.origin,
        review: review,
        rating: rating,
      );

      _updateRateState = updateRateState.copyWith(
        data: result,
        status: StateStatus.success,
      );
      if (singleRateState.id == updateRateState.id
        && singleRateState.data != null) {
        _singleRateState = singleRateState.copyWith(
          data: updateRateState.data,
        );
      }
      var indexListId = (listRateState.data ?? []).indexWhere((e) => e.characterId == updateRateState.id);
      if (indexListId >= 0) {
        _listRateState = listRateState.copyWith(
          data: listRateState.data?.map((e) {
            if (e.characterId == updateRateState.id) {
              return updateRateState.data!;
            }

            return e;
          }).toList(),
        );
      }
    } on Exception catch (e) {
      _updateRateState = updateRateState.copyWith(
        status: StateStatus.failed,
        error: e,
      );
    } catch (e) {
      _updateRateState = updateRateState.copyWith(
        status: StateStatus.failed,
      );
    } finally {
      notifyListeners();
    }
  }

  SingleRateState _singleRateState = SingleRateState();
  SingleRateState get singleRateState => _singleRateState;

  void getSingleRate(int id) async {
    try {
      _singleRateState = SingleRateState(
        id: id,
        status: StateStatus.loading,
      );
      notifyListeners();

      var result = repository.getSingleRate(id: '$id');

      _singleRateState = singleRateState.copyWith(
        status: StateStatus.success,
        data: result,
      );
    } catch (e) {
      _singleRateState = singleRateState.copyWith(
        status: StateStatus.failed,
      );
    } finally {
      notifyListeners();
    }
  }

  ListRateState _listRateState = ListRateState();
  ListRateState get listRateState => _listRateState;

  void getListRate() async {
    try {
      _listRateState = ListRateState(
        status: StateStatus.loading,
      );
      notifyListeners();

      var result = repository.getListRateModel();

      _listRateState = listRateState.copyWith(
        status: StateStatus.success,
        data: result,
      );
    } catch (e) {
      _listRateState = listRateState.copyWith(
        status: StateStatus.failed,
      );
    } finally {
      notifyListeners();
    }
  }
  
  DeleteRateState _deleteRateState = DeleteRateState();
  DeleteRateState get deleteRateState => _deleteRateState;
  
  void deleteRate(int id) async {
    try {
      _deleteRateState = DeleteRateState(
        id: id,
        status: StateStatus.loading,
      );
      notifyListeners();

      await repository.deleteRate(id: id);

      _deleteRateState = deleteRateState.copyWith(
        status: StateStatus.success,
        id: id,
      );
      if (singleRateState.id == id) {
        _singleRateState = SingleRateState(
          id: singleRateState.id,
          status: singleRateState.status,
          error: singleRateState.error,
        );
      }
      if ((listRateState.data ?? []).isNotEmpty) {
        int indexDeletedData = (listRateState.data ?? []).indexWhere((e) => e.characterId == id);
        if (indexDeletedData >= 0) {
          final updatedList = (listRateState.data ?? []).toList()
            ..removeAt(indexDeletedData);

          _listRateState = listRateState.copyWith(
            data: updatedList,
          );
        }
      }
    } catch (e) {
      _deleteRateState = deleteRateState.copyWith(
        status: StateStatus.failed,
      );
    } finally {
      notifyListeners();
    }
  }
}