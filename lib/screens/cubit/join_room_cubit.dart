import 'package:bloc/bloc.dart';
import 'package:queezy/model/result.dart';
import 'package:queezy/screens/models/room_model.dart';
import 'package:queezy/screens/service/queezy_service.dart';

class JoinRoomCubit extends Cubit<Result<JoinRoomModel>> {
  final RestClient _queezyService;
  JoinRoomCubit(this._queezyService) : super(Result(isLoading: false));

  Future<void> join({required String roomCode}) async {
    emit(Result.isLoading());
    final response = await _queezyService.joinRoom(roomCode);
    if (response.isSuccess) {
      emit(Result.data(response.data!));
    } else {
      emit(Result.error(response.error));
    }
  }
}
