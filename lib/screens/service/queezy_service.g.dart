// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'queezy_service.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: unnecessary_brace_in_string_interps,no_leading_underscores_for_local_identifiers,unused_element,unnecessary_string_interpolations

class _RestClient implements RestClient {
  _RestClient(this._dio, {this.baseUrl, this.errorLogger}) {
    baseUrl ??= 'http://localhost:3001//api/';
  }

  final Dio _dio;

  String? baseUrl;

  final ParseErrorLogger? errorLogger;

  Future<ApiResponse<GameSession>> _createGame({
    String? roomcode,
    bool? singlePlayer,
  }) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    final _data = {'roomCode': roomcode, 'singlePlayer': singlePlayer};
    _data.removeWhere((k, v) => v == null);
    final _options = _setStreamType<ApiResponse<GameSession>>(
      Options(method: 'POST', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            'create_game',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<GameSession> _value;
    try {
      _value = ApiResponse<GameSession>.fromJson(
        _result.data!,
        (json) => GameSession.fromJson(json as Map<String, dynamic>),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse<GameSession>> createGame({
    String? roomcode,
    bool? singlePlayer,
  }) {
    return ResultCallAdapter<GameSession>().adapt(
      () => _createGame(roomcode: roomcode, singlePlayer: singlePlayer),
    );
  }

  Future<ApiResponse<GameDetail>> _gameDetails(
    int? sessionId,
    int? playerId,
  ) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<ApiResponse<GameDetail>>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            'game_details/${sessionId}/player/${playerId}',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<GameDetail> _value;
    try {
      _value = ApiResponse<GameDetail>.fromJson(
        _result.data!,
        (json) => GameDetail.fromJson(json as Map<String, dynamic>),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse<GameDetail>> gameDetails(int? sessionId, int? playerId) {
    return ResultCallAdapter<GameDetail>().adapt(
      () => _gameDetails(sessionId, playerId),
    );
  }

  Future<ApiResponse<List<PlayerScore>>> _getPlayerScore(int? sessionId) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<ApiResponse<List<PlayerScore>>>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            'game_scores/${sessionId}',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<List<PlayerScore>> _value;
    try {
      _value = ApiResponse<List<PlayerScore>>.fromJson(
        _result.data!,
        (json) =>
            json is List<dynamic>
                ? json
                    .map<PlayerScore>(
                      (i) => PlayerScore.fromJson(i as Map<String, dynamic>),
                    )
                    .toList()
                : List.empty(),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse<List<PlayerScore>>> getPlayerScore(int? sessionId) {
    return ResultCallAdapter<List<PlayerScore>>().adapt(
      () => _getPlayerScore(sessionId),
    );
  }

  Future<ApiResponse<List<LeaderBoardModel>>> _getLeaderBoard() async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<ApiResponse<List<LeaderBoardModel>>>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            'leaderboard',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<List<LeaderBoardModel>> _value;
    try {
      _value = ApiResponse<List<LeaderBoardModel>>.fromJson(
        _result.data!,
        (json) =>
            json is List<dynamic>
                ? json
                    .map<LeaderBoardModel>(
                      (i) =>
                          LeaderBoardModel.fromJson(i as Map<String, dynamic>),
                    )
                    .toList()
                : List.empty(),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse<List<LeaderBoardModel>>> getLeaderBoard() {
    return ResultCallAdapter<List<LeaderBoardModel>>().adapt(
      () => _getLeaderBoard(),
    );
  }

  Future<ApiResponse<RoomModel>> _createRoom({
    String? type,
    String? difficulty,
    num? category,
  }) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    final _data = {
      'type': type,
      'difficulty': difficulty,
      'categoryId': category,
    };
    _data.removeWhere((k, v) => v == null);
    final _options = _setStreamType<ApiResponse<RoomModel>>(
      Options(method: 'POST', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            'create_room',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<RoomModel> _value;
    try {
      _value = ApiResponse<RoomModel>.fromJson(
        _result.data!,
        (json) => RoomModel.fromJson(json as Map<String, dynamic>),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse<RoomModel>> createRoom({
    String? type,
    String? difficulty,
    num? category,
  }) {
    return ResultCallAdapter<RoomModel>().adapt(
      () => _createRoom(type: type, difficulty: difficulty, category: category),
    );
  }

  Future<ApiResponse<List<AvatarModel>>> _getAvatarList() async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<ApiResponse<List<AvatarModel>>>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            'avatars',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<List<AvatarModel>> _value;
    try {
      _value = ApiResponse<List<AvatarModel>>.fromJson(
        _result.data!,
        (json) =>
            json is List<dynamic>
                ? json
                    .map<AvatarModel>(
                      (i) => AvatarModel.fromJson(i as Map<String, dynamic>),
                    )
                    .toList()
                : List.empty(),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse<List<AvatarModel>>> getAvatarList() {
    return ResultCallAdapter<List<AvatarModel>>().adapt(() => _getAvatarList());
  }

  Future<ApiResponse<JoinRoomModel>> _joinRoom(String roomCode) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = {'roomCode': roomCode};
    final _options = _setStreamType<ApiResponse<JoinRoomModel>>(
      Options(method: 'POST', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            'join_room',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<JoinRoomModel> _value;
    try {
      _value = ApiResponse<JoinRoomModel>.fromJson(
        _result.data!,
        (json) => JoinRoomModel.fromJson(json as Map<String, dynamic>),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse<JoinRoomModel>> joinRoom(String roomCode) {
    return ResultCallAdapter<JoinRoomModel>().adapt(() => _joinRoom(roomCode));
  }

  Future<ApiResponse<JoinRoomModel>> _getActiveRoom() async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<ApiResponse<JoinRoomModel>>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            'active_room',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    late ApiResponse<JoinRoomModel> _value;
    try {
      _value = ApiResponse<JoinRoomModel>.fromJson(
        _result.data!,
        (json) => JoinRoomModel.fromJson(json as Map<String, dynamic>),
      );
    } on Object catch (e, s) {
      errorLogger?.logError(e, s, _options);
      rethrow;
    }
    return _value;
  }

  @override
  Future<ApiResponse<JoinRoomModel>> getActiveRoom() {
    return ResultCallAdapter<JoinRoomModel>().adapt(() => _getActiveRoom());
  }

  RequestOptions _setStreamType<T>(RequestOptions requestOptions) {
    if (T != dynamic &&
        !(requestOptions.responseType == ResponseType.bytes ||
            requestOptions.responseType == ResponseType.stream)) {
      if (T == String) {
        requestOptions.responseType = ResponseType.plain;
      } else {
        requestOptions.responseType = ResponseType.json;
      }
    }
    return requestOptions;
  }

  String _combineBaseUrls(String dioBaseUrl, String? baseUrl) {
    if (baseUrl == null || baseUrl.trim().isEmpty) {
      return dioBaseUrl;
    }

    final url = Uri.parse(baseUrl);

    if (url.isAbsolute) {
      return url.toString();
    }

    return Uri.parse(dioBaseUrl).resolveUri(url).toString();
  }
}
