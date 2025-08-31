// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'figma_node.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FigmaNode {

 String get id; String get name;@JsonKey(unknownEnumValue: FigmaNodeType.unknown) FigmaNodeType get type;@JsonKey(name: 'children', fromJson: _parseChildrenToMap) Map<String, FigmaNode> get childrenById;
/// Create a copy of FigmaNode
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FigmaNodeCopyWith<FigmaNode> get copyWith => _$FigmaNodeCopyWithImpl<FigmaNode>(this as FigmaNode, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FigmaNode&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other.childrenById, childrenById));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,type,const DeepCollectionEquality().hash(childrenById));

@override
String toString() {
  return 'FigmaNode(id: $id, name: $name, type: $type, childrenById: $childrenById)';
}


}

/// @nodoc
abstract mixin class $FigmaNodeCopyWith<$Res>  {
  factory $FigmaNodeCopyWith(FigmaNode value, $Res Function(FigmaNode) _then) = _$FigmaNodeCopyWithImpl;
@useResult
$Res call({
 String id, String name,@JsonKey(unknownEnumValue: FigmaNodeType.unknown) FigmaNodeType type,@JsonKey(name: 'children', fromJson: _parseChildrenToMap) Map<String, FigmaNode> childrenById
});




}
/// @nodoc
class _$FigmaNodeCopyWithImpl<$Res>
    implements $FigmaNodeCopyWith<$Res> {
  _$FigmaNodeCopyWithImpl(this._self, this._then);

  final FigmaNode _self;
  final $Res Function(FigmaNode) _then;

/// Create a copy of FigmaNode
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? type = null,Object? childrenById = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as FigmaNodeType,childrenById: null == childrenById ? _self.childrenById : childrenById // ignore: cast_nullable_to_non_nullable
as Map<String, FigmaNode>,
  ));
}

}


/// Adds pattern-matching-related methods to [FigmaNode].
extension FigmaNodePatterns on FigmaNode {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FigmaNode value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FigmaNode() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FigmaNode value)  $default,){
final _that = this;
switch (_that) {
case _FigmaNode():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FigmaNode value)?  $default,){
final _that = this;
switch (_that) {
case _FigmaNode() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(unknownEnumValue: FigmaNodeType.unknown)  FigmaNodeType type, @JsonKey(name: 'children', fromJson: _parseChildrenToMap)  Map<String, FigmaNode> childrenById)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FigmaNode() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.childrenById);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(unknownEnumValue: FigmaNodeType.unknown)  FigmaNodeType type, @JsonKey(name: 'children', fromJson: _parseChildrenToMap)  Map<String, FigmaNode> childrenById)  $default,) {final _that = this;
switch (_that) {
case _FigmaNode():
return $default(_that.id,_that.name,_that.type,_that.childrenById);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name, @JsonKey(unknownEnumValue: FigmaNodeType.unknown)  FigmaNodeType type, @JsonKey(name: 'children', fromJson: _parseChildrenToMap)  Map<String, FigmaNode> childrenById)?  $default,) {final _that = this;
switch (_that) {
case _FigmaNode() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.childrenById);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _FigmaNode extends FigmaNode {
  const _FigmaNode({required this.id, required this.name, @JsonKey(unknownEnumValue: FigmaNodeType.unknown) required this.type, @JsonKey(name: 'children', fromJson: _parseChildrenToMap) required final  Map<String, FigmaNode> childrenById}): _childrenById = childrenById,super._();
  factory _FigmaNode.fromJson(Map<String, dynamic> json) => _$FigmaNodeFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey(unknownEnumValue: FigmaNodeType.unknown) final  FigmaNodeType type;
 final  Map<String, FigmaNode> _childrenById;
@override@JsonKey(name: 'children', fromJson: _parseChildrenToMap) Map<String, FigmaNode> get childrenById {
  if (_childrenById is EqualUnmodifiableMapView) return _childrenById;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_childrenById);
}


/// Create a copy of FigmaNode
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FigmaNodeCopyWith<_FigmaNode> get copyWith => __$FigmaNodeCopyWithImpl<_FigmaNode>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FigmaNode&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other._childrenById, _childrenById));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,type,const DeepCollectionEquality().hash(_childrenById));

@override
String toString() {
  return 'FigmaNode(id: $id, name: $name, type: $type, childrenById: $childrenById)';
}


}

/// @nodoc
abstract mixin class _$FigmaNodeCopyWith<$Res> implements $FigmaNodeCopyWith<$Res> {
  factory _$FigmaNodeCopyWith(_FigmaNode value, $Res Function(_FigmaNode) _then) = __$FigmaNodeCopyWithImpl;
@override @useResult
$Res call({
 String id, String name,@JsonKey(unknownEnumValue: FigmaNodeType.unknown) FigmaNodeType type,@JsonKey(name: 'children', fromJson: _parseChildrenToMap) Map<String, FigmaNode> childrenById
});




}
/// @nodoc
class __$FigmaNodeCopyWithImpl<$Res>
    implements _$FigmaNodeCopyWith<$Res> {
  __$FigmaNodeCopyWithImpl(this._self, this._then);

  final _FigmaNode _self;
  final $Res Function(_FigmaNode) _then;

/// Create a copy of FigmaNode
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? type = null,Object? childrenById = null,}) {
  return _then(_FigmaNode(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as FigmaNodeType,childrenById: null == childrenById ? _self._childrenById : childrenById // ignore: cast_nullable_to_non_nullable
as Map<String, FigmaNode>,
  ));
}


}

// dart format on
