// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'megatest_base_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MegaTestBaseResponse<T> _$MegaTestBaseResponseFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    MegaTestBaseResponse<T>(
      _$nullableGenericFromJson(json['data'], fromJsonT),
      json['status'] as String?,
      json['message'] as String?,
    );

Map<String, dynamic> _$MegaTestBaseResponseToJson<T>(
  MegaTestBaseResponse<T> instance,
  Object? Function(T value) toJsonT,
) =>
    <String, dynamic>{
      'data': _$nullableGenericToJson(instance.data, toJsonT),
      'status': instance.status,
      'message': instance.message,
    };

T? _$nullableGenericFromJson<T>(
  Object? input,
  T Function(Object? json) fromJson,
) =>
    input == null ? null : fromJson(input);

Object? _$nullableGenericToJson<T>(
  T? input,
  Object? Function(T value) toJson,
) =>
    input == null ? null : toJson(input);

MegaTestBaseListResponse<T> _$MegaTestBaseListResponseFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    MegaTestBaseListResponse<T>(
      status: json['status'] as String?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)?.map(fromJsonT).toList(),
    );

Map<String, dynamic> _$MegaTestBaseListResponseToJson<T>(
  MegaTestBaseListResponse<T> instance,
  Object? Function(T value) toJsonT,
) =>
    <String, dynamic>{
      'data': instance.data?.map(toJsonT).toList(),
      'message': instance.message,
      'status': instance.status,
    };
