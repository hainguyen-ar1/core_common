import 'package:json_annotation/json_annotation.dart';
import 'package:collection/collection.dart';
part 'megatest_base_response.g.dart';

MegaTestBaseResponse<T> deserializeBaseResponse<T>(List params) =>
    MegaTestBaseResponse.fromJson(params.firstOrNull, params.lastOrNull);
Map<String, dynamic> serializeBaseResponse<T>(List params) =>
    params.firstOrNull?.toJson(params.lastOrNull);

@JsonSerializable(
  genericArgumentFactories: true,
)
class MegaTestBaseResponse<T> {
  final T? data;
  final String? status;
  final String? message;
  MegaTestBaseResponse(this.data, this.status, this.message);

  factory MegaTestBaseResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _$MegaTestBaseResponseFromJson(json, fromJsonT);
  Map<String, dynamic> toJson(Object Function(T value) toJsonT) =>
      _$MegaTestBaseResponseToJson(this, toJsonT);
}

@JsonSerializable(genericArgumentFactories: true)
class MegaTestBaseListResponse<T> {
  MegaTestBaseListResponse({
    this.status,
    this.message,
    this.data,
  });

  factory MegaTestBaseListResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic) fromJsonT,
  ) =>
      _$MegaTestBaseListResponseFromJson(json, fromJsonT);

  final List<T>? data;
  final String? message;
  final String? status;
}
