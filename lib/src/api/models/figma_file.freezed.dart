// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'figma_file.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FigmaFile {

 String get name; DateTime get lastModified;@JsonKey(name: 'nodes', fromJson: _parseDocumentNode) FigmaNode get documentNode;
/// Create a copy of FigmaFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FigmaFileCopyWith<FigmaFile> get copyWith => _$FigmaFileCopyWithImpl<FigmaFile>(this as FigmaFile, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FigmaFile&&(identical(other.name, name) || other.name == name)&&(identical(other.lastModified, lastModified) || other.lastModified == lastModified)&&(identical(other.documentNode, documentNode) || other.documentNode == documentNode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,lastModified,documentNode);

@override
String toString() {
  return 'FigmaFile(name: $name, lastModified: $lastModified, documentNode: $documentNode)';
}


}

/// @nodoc
abstract mixin class $FigmaFileCopyWith<$Res>  {
  factory $FigmaFileCopyWith(FigmaFile value, $Res Function(FigmaFile) _then) = _$FigmaFileCopyWithImpl;
@useResult
$Res call({
 String name, DateTime lastModified,@JsonKey(name: 'nodes', fromJson: _parseDocumentNode) FigmaNode documentNode
});


$FigmaNodeCopyWith<$Res> get documentNode;

}
/// @nodoc
class _$FigmaFileCopyWithImpl<$Res>
    implements $FigmaFileCopyWith<$Res> {
  _$FigmaFileCopyWithImpl(this._self, this._then);

  final FigmaFile _self;
  final $Res Function(FigmaFile) _then;

/// Create a copy of FigmaFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? lastModified = null,Object? documentNode = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,lastModified: null == lastModified ? _self.lastModified : lastModified // ignore: cast_nullable_to_non_nullable
as DateTime,documentNode: null == documentNode ? _self.documentNode : documentNode // ignore: cast_nullable_to_non_nullable
as FigmaNode,
  ));
}
/// Create a copy of FigmaFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FigmaNodeCopyWith<$Res> get documentNode {
  
  return $FigmaNodeCopyWith<$Res>(_self.documentNode, (value) {
    return _then(_self.copyWith(documentNode: value));
  });
}
}


/// Adds pattern-matching-related methods to [FigmaFile].
extension FigmaFilePatterns on FigmaFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FigmaFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FigmaFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FigmaFile value)  $default,){
final _that = this;
switch (_that) {
case _FigmaFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FigmaFile value)?  $default,){
final _that = this;
switch (_that) {
case _FigmaFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  DateTime lastModified, @JsonKey(name: 'nodes', fromJson: _parseDocumentNode)  FigmaNode documentNode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FigmaFile() when $default != null:
return $default(_that.name,_that.lastModified,_that.documentNode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  DateTime lastModified, @JsonKey(name: 'nodes', fromJson: _parseDocumentNode)  FigmaNode documentNode)  $default,) {final _that = this;
switch (_that) {
case _FigmaFile():
return $default(_that.name,_that.lastModified,_that.documentNode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  DateTime lastModified, @JsonKey(name: 'nodes', fromJson: _parseDocumentNode)  FigmaNode documentNode)?  $default,) {final _that = this;
switch (_that) {
case _FigmaFile() when $default != null:
return $default(_that.name,_that.lastModified,_that.documentNode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _FigmaFile extends FigmaFile {
  const _FigmaFile({required this.name, required this.lastModified, @JsonKey(name: 'nodes', fromJson: _parseDocumentNode) required this.documentNode}): super._();
  factory _FigmaFile.fromJson(Map<String, dynamic> json) => _$FigmaFileFromJson(json);

@override final  String name;
@override final  DateTime lastModified;
@override@JsonKey(name: 'nodes', fromJson: _parseDocumentNode) final  FigmaNode documentNode;

/// Create a copy of FigmaFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FigmaFileCopyWith<_FigmaFile> get copyWith => __$FigmaFileCopyWithImpl<_FigmaFile>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FigmaFile&&(identical(other.name, name) || other.name == name)&&(identical(other.lastModified, lastModified) || other.lastModified == lastModified)&&(identical(other.documentNode, documentNode) || other.documentNode == documentNode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,lastModified,documentNode);

@override
String toString() {
  return 'FigmaFile(name: $name, lastModified: $lastModified, documentNode: $documentNode)';
}


}

/// @nodoc
abstract mixin class _$FigmaFileCopyWith<$Res> implements $FigmaFileCopyWith<$Res> {
  factory _$FigmaFileCopyWith(_FigmaFile value, $Res Function(_FigmaFile) _then) = __$FigmaFileCopyWithImpl;
@override @useResult
$Res call({
 String name, DateTime lastModified,@JsonKey(name: 'nodes', fromJson: _parseDocumentNode) FigmaNode documentNode
});


@override $FigmaNodeCopyWith<$Res> get documentNode;

}
/// @nodoc
class __$FigmaFileCopyWithImpl<$Res>
    implements _$FigmaFileCopyWith<$Res> {
  __$FigmaFileCopyWithImpl(this._self, this._then);

  final _FigmaFile _self;
  final $Res Function(_FigmaFile) _then;

/// Create a copy of FigmaFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? lastModified = null,Object? documentNode = null,}) {
  return _then(_FigmaFile(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,lastModified: null == lastModified ? _self.lastModified : lastModified // ignore: cast_nullable_to_non_nullable
as DateTime,documentNode: null == documentNode ? _self.documentNode : documentNode // ignore: cast_nullable_to_non_nullable
as FigmaNode,
  ));
}

/// Create a copy of FigmaFile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FigmaNodeCopyWith<$Res> get documentNode {
  
  return $FigmaNodeCopyWith<$Res>(_self.documentNode, (value) {
    return _then(_self.copyWith(documentNode: value));
  });
}
}

// dart format on
