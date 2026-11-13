//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'payment_method_split.g.dart';

/// PaymentMethodSplit
///
/// Properties:
/// * [count] 
/// * [method] 
@BuiltValue()
abstract class PaymentMethodSplit implements Built<PaymentMethodSplit, PaymentMethodSplitBuilder> {
  @BuiltValueField(wireName: r'count')
  int get count;

  @BuiltValueField(wireName: r'method')
  String get method;

  PaymentMethodSplit._();

  factory PaymentMethodSplit([void updates(PaymentMethodSplitBuilder b)]) = _$PaymentMethodSplit;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PaymentMethodSplitBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PaymentMethodSplit> get serializer => _$PaymentMethodSplitSerializer();
}

class _$PaymentMethodSplitSerializer implements PrimitiveSerializer<PaymentMethodSplit> {
  @override
  final Iterable<Type> types = const [PaymentMethodSplit, _$PaymentMethodSplit];

  @override
  final String wireName = r'PaymentMethodSplit';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PaymentMethodSplit object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'count';
    yield serializers.serialize(
      object.count,
      specifiedType: const FullType(int),
    );
    yield r'method';
    yield serializers.serialize(
      object.method,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PaymentMethodSplit object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PaymentMethodSplitBuilder result,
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
        case r'method':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.method = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PaymentMethodSplit deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PaymentMethodSplitBuilder();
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


