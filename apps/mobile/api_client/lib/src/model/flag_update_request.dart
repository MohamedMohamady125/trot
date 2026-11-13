//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'flag_update_request.g.dart';

/// FlagUpdateRequest
///
/// Properties:
/// * [enabled] 
/// * [rolloutPercent] 
@BuiltValue()
abstract class FlagUpdateRequest implements Built<FlagUpdateRequest, FlagUpdateRequestBuilder> {
  @BuiltValueField(wireName: r'enabled')
  bool? get enabled;

  @BuiltValueField(wireName: r'rollout_percent')
  int? get rolloutPercent;

  FlagUpdateRequest._();

  factory FlagUpdateRequest([void updates(FlagUpdateRequestBuilder b)]) = _$FlagUpdateRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(FlagUpdateRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<FlagUpdateRequest> get serializer => _$FlagUpdateRequestSerializer();
}

class _$FlagUpdateRequestSerializer implements PrimitiveSerializer<FlagUpdateRequest> {
  @override
  final Iterable<Type> types = const [FlagUpdateRequest, _$FlagUpdateRequest];

  @override
  final String wireName = r'FlagUpdateRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    FlagUpdateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.enabled != null) {
      yield r'enabled';
      yield serializers.serialize(
        object.enabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.rolloutPercent != null) {
      yield r'rollout_percent';
      yield serializers.serialize(
        object.rolloutPercent,
        specifiedType: const FullType.nullable(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    FlagUpdateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required FlagUpdateRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.enabled = valueDes;
          break;
        case r'rollout_percent':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.rolloutPercent = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  FlagUpdateRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = FlagUpdateRequestBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}


