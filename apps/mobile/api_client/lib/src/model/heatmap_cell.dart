//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'heatmap_cell.g.dart';

/// HeatmapCell
///
/// Properties:
/// * [count] 
/// * [dow] 
/// * [hour] 
@BuiltValue()
abstract class HeatmapCell implements Built<HeatmapCell, HeatmapCellBuilder> {
  @BuiltValueField(wireName: r'count')
  int get count;

  @BuiltValueField(wireName: r'dow')
  int get dow;

  @BuiltValueField(wireName: r'hour')
  int get hour;

  HeatmapCell._();

  factory HeatmapCell([void updates(HeatmapCellBuilder b)]) = _$HeatmapCell;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(HeatmapCellBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<HeatmapCell> get serializer => _$HeatmapCellSerializer();
}

class _$HeatmapCellSerializer implements PrimitiveSerializer<HeatmapCell> {
  @override
  final Iterable<Type> types = const [HeatmapCell, _$HeatmapCell];

  @override
  final String wireName = r'HeatmapCell';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    HeatmapCell object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'count';
    yield serializers.serialize(
      object.count,
      specifiedType: const FullType(int),
    );
    yield r'dow';
    yield serializers.serialize(
      object.dow,
      specifiedType: const FullType(int),
    );
    yield r'hour';
    yield serializers.serialize(
      object.hour,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    HeatmapCell object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required HeatmapCellBuilder result,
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
        case r'dow':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.dow = valueDes;
          break;
        case r'hour':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.hour = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  HeatmapCell deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = HeatmapCellBuilder();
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


