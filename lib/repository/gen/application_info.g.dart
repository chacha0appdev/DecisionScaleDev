// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../application_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ApplicationInfo _$ApplicationInfoFromJson(Map<String, dynamic> json) =>
    _ApplicationInfo(
      language: json['language'] as String,
      needPinLock: json['needPinLock'] as bool,
      isNotification: json['isNotification'] as bool,
    );

Map<String, dynamic> _$ApplicationInfoToJson(_ApplicationInfo instance) =>
    <String, dynamic>{
      'language': instance.language,
      'needPinLock': instance.needPinLock,
      'isNotification': instance.isNotification,
    };
