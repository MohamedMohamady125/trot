//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'dart:core';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:one_of/any_of.dart';

part 'by_kind_inner_value.g.dart';

/// ByKindInnerValue
@BuiltValue()
abstract class ByKindInnerValue implements Built<ByKindInnerValue, ByKindInnerValueBuilder> {
  /// Any Of [String], [int]
  AnyOf get anyOf;

  ByKindInnerValue._();

  factory ByKindInnerValue([void updates(ByKindInnerValueBuilder b)]) = _$ByKindInnerValue;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ByKindInnerValueBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ByKindInnerValue> get serializer => _$ByKindInnerValueSerializer();
}

class _$ByKindInnerValueSerializer implements PrimitiveSerializer<ByKindInnerValue> {
  @override
  final Iterable<Type> types = const [ByKindInnerValue, _$ByKindInnerValue];

  @override
  final String wireName = r'ByKindInnerValue';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ByKindInnerValue object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
  }

  @override
  Object serialize(
    Serializers serializers,
    ByKindInnerValue object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final anyOf = object.anyOf;
    return serializers.serialize(anyOf, specifiedType: FullType(AnyOf, anyOf.types.map((type) => FullType(type)).toList()))!;
  }

  @override
  ByKindInnerValue deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ByKindInnerValueBuilder();
    Object? anyOfDataSrc;
    final targetType = const FullType(AnyOf, [FullType(String), FullType(int), ]);
    anyOfDataSrc = serialized;
    result.anyOf = serializers.deserialize(anyOfDataSrc, specifiedType: targetType) as AnyOf;
    return result.build();
  }
}


