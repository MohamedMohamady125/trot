//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:campus_api/src/model/user_status.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'user_status_update_request.g.dart';

/// UserStatusUpdateRequest
///
/// Properties:
/// * [reason] 
/// * [status] 
@BuiltValue()
abstract class UserStatusUpdateRequest implements Built<UserStatusUpdateRequest, UserStatusUpdateRequestBuilder> {
  @BuiltValueField(wireName: r'reason')
  String? get reason;

  @BuiltValueField(wireName: r'status')
  UserStatus get status;
  // enum statusEnum {  active,  suspended,  banned,  };

  UserStatusUpdateRequest._();

  factory UserStatusUpdateRequest([void updates(UserStatusUpdateRequestBuilder b)]) = _$UserStatusUpdateRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UserStatusUpdateRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UserStatusUpdateRequest> get serializer => _$UserStatusUpdateRequestSerializer();
}

class _$UserStatusUpdateRequestSerializer implements PrimitiveSerializer<UserStatusUpdateRequest> {
  @override
  final Iterable<Type> types = const [UserStatusUpdateRequest, _$UserStatusUpdateRequest];

  @override
  final String wireName = r'UserStatusUpdateRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UserStatusUpdateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.reason != null) {
      yield r'reason';
      yield serializers.serialize(
        object.reason,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(UserStatus),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    UserStatusUpdateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UserStatusUpdateRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.reason = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(UserStatus),
          ) as UserStatus;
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
  UserStatusUpdateRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UserStatusUpdateRequestBuilder();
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


