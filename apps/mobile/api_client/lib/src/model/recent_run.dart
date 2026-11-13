//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'recent_run.g.dart';

/// RecentRun
///
/// Properties:
/// * [feeCents] 
/// * [leavingAt] 
/// * [orders] 
/// * [postedAgo] 
/// * [runner] 
/// * [spot] 
/// * [status] 
@BuiltValue()
abstract class RecentRun implements Built<RecentRun, RecentRunBuilder> {
  @BuiltValueField(wireName: r'fee_cents')
  int get feeCents;

  @BuiltValueField(wireName: r'leaving_at')
  String get leavingAt;

  @BuiltValueField(wireName: r'orders')
  int get orders;

  @BuiltValueField(wireName: r'posted_ago')
  String get postedAgo;

  @BuiltValueField(wireName: r'runner')
  String get runner;

  @BuiltValueField(wireName: r'spot')
  String get spot;

  @BuiltValueField(wireName: r'status')
  String get status;

  RecentRun._();

  factory RecentRun([void updates(RecentRunBuilder b)]) = _$RecentRun;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RecentRunBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RecentRun> get serializer => _$RecentRunSerializer();
}

class _$RecentRunSerializer implements PrimitiveSerializer<RecentRun> {
  @override
  final Iterable<Type> types = const [RecentRun, _$RecentRun];

  @override
  final String wireName = r'RecentRun';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RecentRun object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'fee_cents';
    yield serializers.serialize(
      object.feeCents,
      specifiedType: const FullType(int),
    );
    yield r'leaving_at';
    yield serializers.serialize(
      object.leavingAt,
      specifiedType: const FullType(String),
    );
    yield r'orders';
    yield serializers.serialize(
      object.orders,
      specifiedType: const FullType(int),
    );
    yield r'posted_ago';
    yield serializers.serialize(
      object.postedAgo,
      specifiedType: const FullType(String),
    );
    yield r'runner';
    yield serializers.serialize(
      object.runner,
      specifiedType: const FullType(String),
    );
    yield r'spot';
    yield serializers.serialize(
      object.spot,
      specifiedType: const FullType(String),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RecentRun object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RecentRunBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'fee_cents':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.feeCents = valueDes;
          break;
        case r'leaving_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.leavingAt = valueDes;
          break;
        case r'orders':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.orders = valueDes;
          break;
        case r'posted_ago':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.postedAgo = valueDes;
          break;
        case r'runner':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.runner = valueDes;
          break;
        case r'spot':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.spot = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.status = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RecentRun deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RecentRunBuilder();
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


