import 'package:dio/dio.dart';
import 'package:queezy/screens/models/api_response.dart';
import 'package:queezy/screens/models/avatar_model.dart';
import 'package:queezy/screens/models/player_score.dart';
import 'package:queezy/screens/models/room_model.dart';
import 'package:queezy/service/dio_exceptions.dart';
import 'package:queezy/service/dio_instance.dart';
import 'package:queezy/screens/models/queezy_model.dart';
import 'package:queezy/service/token_service.dart';
import 'package:retrofit/retrofit.dart';

import '../../common/common.dart';

part "queezy_service.g.dart";

class QueezyService {
  QueezyService();

  Future<GameSession> createGame({
    String? difficulity,
    num? category,
    String? type,
    String? roomcode,
    bool singlePlayer = false,
  }) async {
    try {
      final response = await DioSingleton.instance.dio.post(
        "create_game",
        data: {"roomCode": roomcode, "singlePlayer": singlePlayer},
      );
      final body = response.data;
      return GameSession.fromJson(body);
    } on DioException catch (e) {
      print("signup error: $e");
      throw DioExceptions.fromDioError(e);
    } catch (e) {
      rethrow;
    }
  }

  Future<List<PlayerScore>> getPlayerScore(int? sessionId) async {
    try {
      final response = await DioSingleton.instance.dio.get("game_scores/$sessionId");
      final body = response.data;
      final jsonResponse = body["data"] as List<dynamic>;
      return jsonResponse.map((e) => PlayerScore.fromJson(e)).toList();
    } on DioException catch (e) {
      print("signup error: $e");
      throw DioExceptions.fromDioError(e);
    } catch (e) {
      rethrow;
    }
  }

  Future<RoomModel> createRoom({String? type, String? difficulty, num? category}) async {
    try {
      final response = await DioSingleton.instance.dio.post(
        "create_room",
        data: {"type": type, "difficulty": difficulty, "categoryId": category},
      );
      final body = response.data;
      return RoomModel.fromJson(body['data']);
    } on DioException catch (e) {
      print("signup error: $e");
      throw DioExceptions.fromDioError(e);
    } on Exception {
      rethrow;
    }
  }

  Future<List<AvatarModel>> getAvatarList() async {
    try {
      final response = await DioSingleton.instance.dio.get("avatars");
      final data = response.data?["data"];
      if (data == null) throw "No data found";
      final jsonResponse = data as List<dynamic>;
      return jsonResponse.map((e) => AvatarModel.fromJson(e)).toList();
    } on DioException catch (e) {
      print("signup error: $e");
      throw DioExceptions.fromDioError(e);
    } catch (e) {
      rethrow;
    }
  }

  Future<JoinRoomModel> joinRoom({required String roomCode}) async {
    try {
      final response = await DioSingleton.instance.dio.post(
        "join_room",
        data: {"roomCode": roomCode},
      );
      final body = response.data;
      return JoinRoomModel.fromJson(body['data']);
    } on DioException catch (e) {
      throw DioExceptions.fromDioError(e);
    } on Exception {
      rethrow;
    }
  }

  Future<JoinRoomModel?> getActiveRoom() async {
    try {
      final response = await DioSingleton.instance.dio.get("active_room");
      final body = response.data;
      return JoinRoomModel.fromJson(body['data']);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.badResponse) return null;
      throw DioExceptions.fromDioError(e);
    } on Exception {
      rethrow;
    }
  }

  Future<List<LeaderBoardModel>> getLeaderBoard() async {
    try {
      final response = await DioSingleton.instance.dio.get("leaderboard");
      final data = response.data?["data"];
      if (data == null) throw "No data found";
      final jsonResponse = data as List<dynamic>;
      return jsonResponse.map((e) => LeaderBoardModel.fromJson(e)).toList();
    } on DioException catch (e) {
      print("signup error: $e");
      throw DioExceptions.fromDioError(e);
    } on Exception {
      rethrow;
    }
  }

  Future<GameDetail> gameDetails(int? sessionId, int? playerId) async {
    try {
      final response = await DioSingleton.instance.dio.get(
        "game_details/$sessionId/player/$playerId",
      );
      final data = response.data?["data"];
      if (data == null) throw "No data found";
      return GameDetail.fromJson(data);
    } on DioException catch (e) {
      throw DioExceptions.fromDioError(e);
    } on Exception {
      rethrow;
    }
  }
}

@RestApi(baseUrl: apiUrl, callAdapter: ResultCallAdapter)
abstract class RestClient {
  factory RestClient(Dio dio, {String? baseUrl}) = _RestClient;

  @POST("create_game")
  Future<ApiResponse<GameSession>> createGame({
    @Field("roomCode") String? roomcode,
    @Field("singlePlayer") bool? singlePlayer,
  });

  @GET("game_details/{sessionId}/player/{playerId}")
  Future<ApiResponse<GameDetail>> gameDetails(
    @Path("sessionId") int? sessionId,
    @Path("playerId") int? playerId,
  );

  @GET("game_scores/{sessionId}")
  Future<ApiResponse<List<PlayerScore>>> getPlayerScore(@Path("sessionId") int? sessionId);

  @GET("leaderboard")
  Future<ApiResponse<List<LeaderBoardModel>>> getLeaderBoard();

  @POST("create_room")
  Future<ApiResponse<RoomModel>> createRoom({
    @Field("type") String? type,
    @Field("difficulty") String? difficulty,
    @Field("categoryId") num? category,
  });

  @GET("avatars")
  Future<ApiResponse<List<AvatarModel>>> getAvatarList();

  @POST("join_room")
  Future<ApiResponse<JoinRoomModel>> joinRoom(@Field("roomCode") String roomCode);

  @GET("active_room")
  Future<ApiResponse<JoinRoomModel>> getActiveRoom();
}

class ResultCallAdapter<T> extends CallAdapter<Future<ApiResponse<T>>, Future<ApiResponse<T>>> {
  @override
  Future<ApiResponse<T>> adapt(Future<ApiResponse<T>> Function() call) async {
    try {
      final response = await call();
      return ApiResponse.success(response.data);
    } on DioException catch (e) {
      final errorMessage = _handleDioError(e);
      return ApiResponse.failure(errorMessage);
    } catch (e) {
      return ApiResponse.failure(e);
    }
  }

  String _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'Connection timeout. Please try again.';
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode ?? 0;
        final responseData = error.response?.data;
        if (responseData is Map<String, dynamic>) {
          final errorMsg =
              responseData['error'] ?? responseData['message'] ?? 'Server error occurred';
          return errorMsg.toString();
        }
        return 'Server error occurred (Status: $statusCode)';
      case DioExceptionType.cancel:
        return 'Request was cancelled';
      case DioExceptionType.connectionError:
        return 'No internet connection. Please check your network.';
      case DioExceptionType.badCertificate:
        return 'Certificate verification failed';
      case DioExceptionType.unknown:
        return 'Unknown error occurred: ${error.message}';
    }
  }
}

class DioClient {
  late Dio dio;
  final TokenService tokenService;

  DioClient(this.tokenService) {
    dio = Dio(
      BaseOptions(
        connectTimeout: Duration(minutes: 1),
        sendTimeout: Duration(minutes: 1),
        receiveTimeout: Duration(minutes: 1),
      ),
    );
    dio.interceptors.add(tokenService.interceptor);
    dio.interceptors.add(LogInterceptor());
  }
}
