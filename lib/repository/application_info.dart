import 'package:freezed_annotation/freezed_annotation.dart';

part 'gen/application_info.freezed.dart';
part 'gen/application_info.g.dart';

@unfreezed
abstract class ApplicationInfo with _$ApplicationInfo {
  factory ApplicationInfo({
    required String language,
    required bool needPinLock,
    required bool isNotification,
  }) = _ApplicationInfo;

  factory ApplicationInfo.fromJson(Map<String, Object?> json) =>
      _$ApplicationInfoFromJson(json);
}
