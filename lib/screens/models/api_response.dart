import 'package:json_annotation/json_annotation.dart';
part 'api_response.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class ApiResponse<T> {
  final T? data;
  final Object? error;
  final int success;

  ApiResponse({required this.data, required this.error, required this.success});

  ApiResponse.success(this.data) : error = null, success = 1;
  ApiResponse.failure(this.error) : data = null, success = 0;
  bool get isSuccess => success == 1;

  factory ApiResponse.fromJson(Map<String, dynamic> json, T Function(Object? json) fromJsonT) =>
      _$ApiResponseFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _$ApiResponseToJson(this, toJsonT);
}
