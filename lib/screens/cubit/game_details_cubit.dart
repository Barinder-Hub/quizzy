import 'package:flutter_bloc/flutter_bloc.dart';

import '../../model/result.dart';
import '../models/room_model.dart';
import '../service/queezy_service.dart';

class GameDetailsCubit extends Cubit<Result<GameDetail>> {
  final RestClient _queezyService;
  GameDetailsCubit(this._queezyService) : super(Result.isLoading());

  Future<void> getGameDetails(int? sessionId, int? playerId) async {
    final response = await _queezyService.gameDetails(sessionId, playerId);
    if (response.isSuccess) {
      emit(Result.data(response.data!));
    } else {
      emit(Result.error(response.error));
    }
  }
}
