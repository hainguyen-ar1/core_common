import 'package:json_annotation/json_annotation.dart';
import 'package:collection/collection.dart';
part 'base_response.g.dart';

BaseResponse<T> deserializeBaseResponse<T>(List params) =>
    BaseResponse.fromJson(params.firstOrNull, params.lastOrNull);
Map<String, dynamic> serializeBaseResponse<T>(List params) =>
    params.firstOrNull?.toJson(params.lastOrNull);

@JsonSerializable(
  genericArgumentFactories: true,
)
class BaseResponse<T> {
  final T? data;
  @JsonKey(name: 'is_success')
  final bool? isSuccess;
  final String? message;
  BaseResponse(this.data, this.isSuccess, this.message);

  factory BaseResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _$BaseResponseFromJson(json, fromJsonT);
  Map<String, dynamic> toJson(Object Function(T value) toJsonT) =>
      _$BaseResponseToJson(this, toJsonT);
}

@JsonSerializable()
class GError {
  final int? code;
  final String? message;

  bool isSuccess() => code == 200;

  GError(this.code, this.message);

  factory GError.fromJson(Map<String, dynamic> json) => _$GErrorFromJson(json);

  Map<String, dynamic> toJson() => _$GErrorToJson(this);
}
