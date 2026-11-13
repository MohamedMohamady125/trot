//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'runner_stat.g.dart';

/// RunnerStat
///
/// Properties:
/// * [avgRating] 
/// * [name] 
/// * [runs] 
@BuiltValue()
abstract class RunnerStat implements Built<RunnerStat, RunnerStatBuilder> {
  @BuiltValueField(wireName: r'avg_rating')
  num get avgRating;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'runs')
  int get runs;

  RunnerStat._();

  factory RunnerStat([void updates(RunnerStatBuilder b)]) = _$RunnerStat;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RunnerStatBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RunnerStat> get serializer => _$RunnerStatSerializer();
}

class _$RunnerStatSerializer implements PrimitiveSerializer<RunnerStat> {
  @override
  final Iterable<Type> types = const [RunnerStat, _$RunnerStat];

  @override
  final String wireName = r'RunnerStat';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RunnerStat object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'avg_rating';
    yield serializers.serialize(
      object.avgRating,
      specifiedType: const FullType(num),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'runs';
    yield serializers.serialize(
      object.runs,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RunnerStat object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RunnerStatBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'avg_rating':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.avgRating = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'runs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.runs = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RunnerStat deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RunnerStatBuilder();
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


