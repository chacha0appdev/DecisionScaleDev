// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of '../application_info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ApplicationInfo {

 String get language; set language(String value); bool get needPinLock; set needPinLock(bool value); bool get isNotification; set isNotification(bool value);
/// Create a copy of ApplicationInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApplicationInfoCopyWith<ApplicationInfo> get copyWith => _$ApplicationInfoCopyWithImpl<ApplicationInfo>(this as ApplicationInfo, _$identity);

  /// Serializes this ApplicationInfo to a JSON map.
  Map<String, dynamic> toJson();




@override
String toString() {
  return 'ApplicationInfo(language: $language, needPinLock: $needPinLock, isNotification: $isNotification)';
}


}

/// @nodoc
abstract mixin class $ApplicationInfoCopyWith<$Res>  {
  factory $ApplicationInfoCopyWith(ApplicationInfo value, $Res Function(ApplicationInfo) _then) = _$ApplicationInfoCopyWithImpl;
@useResult
$Res call({
 String language, bool needPinLock, bool isNotification
});




}
/// @nodoc
class _$ApplicationInfoCopyWithImpl<$Res>
    implements $ApplicationInfoCopyWith<$Res> {
  _$ApplicationInfoCopyWithImpl(this._self, this._then);

  final ApplicationInfo _self;
  final $Res Function(ApplicationInfo) _then;

/// Create a copy of ApplicationInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? language = null,Object? needPinLock = null,Object? isNotification = null,}) {
  return _then(_self.copyWith(
language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,needPinLock: null == needPinLock ? _self.needPinLock : needPinLock // ignore: cast_nullable_to_non_nullable
as bool,isNotification: null == isNotification ? _self.isNotification : isNotification // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ApplicationInfo].
extension ApplicationInfoPatterns on ApplicationInfo {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApplicationInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApplicationInfo() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApplicationInfo value)  $default,){
final _that = this;
switch (_that) {
case _ApplicationInfo():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApplicationInfo value)?  $default,){
final _that = this;
switch (_that) {
case _ApplicationInfo() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String language,  bool needPinLock,  bool isNotification)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApplicationInfo() when $default != null:
return $default(_that.language,_that.needPinLock,_that.isNotification);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String language,  bool needPinLock,  bool isNotification)  $default,) {final _that = this;
switch (_that) {
case _ApplicationInfo():
return $default(_that.language,_that.needPinLock,_that.isNotification);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String language,  bool needPinLock,  bool isNotification)?  $default,) {final _that = this;
switch (_that) {
case _ApplicationInfo() when $default != null:
return $default(_that.language,_that.needPinLock,_that.isNotification);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApplicationInfo implements ApplicationInfo {
   _ApplicationInfo({required this.language, required this.needPinLock, required this.isNotification});
  factory _ApplicationInfo.fromJson(Map<String, dynamic> json) => _$ApplicationInfoFromJson(json);

@override  String language;
@override  bool needPinLock;
@override  bool isNotification;

/// Create a copy of ApplicationInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApplicationInfoCopyWith<_ApplicationInfo> get copyWith => __$ApplicationInfoCopyWithImpl<_ApplicationInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApplicationInfoToJson(this, );
}



@override
String toString() {
  return 'ApplicationInfo(language: $language, needPinLock: $needPinLock, isNotification: $isNotification)';
}


}

/// @nodoc
abstract mixin class _$ApplicationInfoCopyWith<$Res> implements $ApplicationInfoCopyWith<$Res> {
  factory _$ApplicationInfoCopyWith(_ApplicationInfo value, $Res Function(_ApplicationInfo) _then) = __$ApplicationInfoCopyWithImpl;
@override @useResult
$Res call({
 String language, bool needPinLock, bool isNotification
});




}
/// @nodoc
class __$ApplicationInfoCopyWithImpl<$Res>
    implements _$ApplicationInfoCopyWith<$Res> {
  __$ApplicationInfoCopyWithImpl(this._self, this._then);

  final _ApplicationInfo _self;
  final $Res Function(_ApplicationInfo) _then;

/// Create a copy of ApplicationInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? language = null,Object? needPinLock = null,Object? isNotification = null,}) {
  return _then(_ApplicationInfo(
language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,needPinLock: null == needPinLock ? _self.needPinLock : needPinLock // ignore: cast_nullable_to_non_nullable
as bool,isNotification: null == isNotification ? _self.isNotification : isNotification // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
