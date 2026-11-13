// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_status.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const UserStatus _$active = const UserStatus._('active');
const UserStatus _$suspended = const UserStatus._('suspended');
const UserStatus _$banned = const UserStatus._('banned');

UserStatus _$valueOf(String name) {
  switch (name) {
    case 'active':
      return _$active;
    case 'suspended':
      return _$suspended;
    case 'banned':
      return _$banned;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<UserStatus> _$values = BuiltSet<UserStatus>(const <UserStatus>[
  _$active,
  _$suspended,
  _$banned,
]);

class _$UserStatusMeta {
  const _$UserStatusMeta();
  UserStatus get active => _$active;
  UserStatus get suspended => _$suspended;
  UserStatus get banned => _$banned;
  UserStatus valueOf(String name) => _$valueOf(name);
  BuiltSet<UserStatus> get values => _$values;
}

abstract class _$UserStatusMixin {
  // ignore: non_constant_identifier_names
  _$UserStatusMeta get UserStatus => const _$UserStatusMeta();
}

Serializer<UserStatus> _$userStatusSerializer = _$UserStatusSerializer();

class _$UserStatusSerializer implements PrimitiveSerializer<UserStatus> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'active': 'active',
    'suspended': 'suspended',
    'banned': 'banned',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'active': 'active',
    'suspended': 'suspended',
    'banned': 'banned',
  };

  @override
  final Iterable<Type> types = const <Type>[UserStatus];
  @override
  final String wireName = 'UserStatus';

  @override
  Object serialize(Serializers serializers, UserStatus object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  UserStatus deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      UserStatus.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
