//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:campus_api/src/model/by_kind_inner_value.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'email_stats.g.dart';

/// EmailStats
///
/// Properties:
/// * [byKind] 
/// * [sent7d] 
@BuiltValue()
abstract class EmailStats implements Built<EmailStats, EmailStatsBuilder> {
  @BuiltValueField(wireName: r'by_kind')
  BuiltList<BuiltMap<String, ByKindInnerValue>> get byKind;

  @BuiltValueField(wireName: r'sent_7d')
  int get sent7d;

  EmailStats._();

  factory EmailStats([void updates(EmailStatsBuilder b)]) = _$EmailStats;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(EmailStatsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<EmailStats> get serializer => _$EmailStatsSerializer();
}

class _$EmailStatsSerializer implements PrimitiveSerializer<EmailStats> {
  @override
  final Iterable<Type> types = const [EmailStats, _$EmailStats];

  @override
  final String wireName = r'EmailStats';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    EmailStats object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'by_kind';
    yield serializers.serialize(
      object.byKind,
      specifiedType: const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType(ByKindInnerValue)])]),
    );
    yield r'sent_7d';
    yield serializers.serialize(
      object.sent7d,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    EmailStats object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required EmailStatsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'by_kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType(ByKindInnerValue)])]),
          ) as BuiltList<BuiltMap<String, ByKindInnerValue>>;
          result.byKind.replace(valueDes);
          break;
        case r'sent_7d':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.sent7d = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  EmailStats deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = EmailStatsBuilder();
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


