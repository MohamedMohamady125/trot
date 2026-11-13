//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'rating_bucket.g.dart';

/// RatingBucket
///
/// Properties:
/// * [count] 
/// * [pct] 
/// * [stars] 
@BuiltValue()
abstract class RatingBucket implements Built<RatingBucket, RatingBucketBuilder> {
  @BuiltValueField(wireName: r'count')
  int get count;

  @BuiltValueField(wireName: r'pct')
  num get pct;

  @BuiltValueField(wireName: r'stars')
  int get stars;

  RatingBucket._();

  factory RatingBucket([void updates(RatingBucketBuilder b)]) = _$RatingBucket;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RatingBucketBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RatingBucket> get serializer => _$RatingBucketSerializer();
}

class _$RatingBucketSerializer implements PrimitiveSerializer<RatingBucket> {
  @override
  final Iterable<Type> types = const [RatingBucket, _$RatingBucket];

  @override
  final String wireName = r'RatingBucket';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RatingBucket object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'count';
    yield serializers.serialize(
      object.count,
      specifiedType: const FullType(int),
    );
    yield r'pct';
    yield serializers.serialize(
      object.pct,
      specifiedType: const FullType(num),
    );
    yield r'stars';
    yield serializers.serialize(
      object.stars,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RatingBucket object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RatingBucketBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.count = valueDes;
          break;
        case r'pct':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.pct = valueDes;
          break;
        case r'stars':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.stars = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RatingBucket deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RatingBucketBuilder();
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


