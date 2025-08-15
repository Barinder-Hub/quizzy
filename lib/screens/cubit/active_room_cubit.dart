import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:queezy/model/result.dart';
import 'package:queezy/screens/models/room_model.dart';
import 'package:queezy/screens/service/queezy_service.dart';

class ActiveRoomCubit extends Cubit<Result<JoinRoomModel?>> {
  final RestClient _restClient;
  ActiveRoomCubit(this._restClient) : super(Result.isLoading()) {
    activeRoom();
  }

  Future<void> activeRoom() async {
    final response = await _restClient.getActiveRoom();
    if (response.isSuccess) {
      emit(Result.data(response.data));
    } else {
      emit(Result.error(response.error));
    }
  }
}
