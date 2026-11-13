//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:campus_api/src/model/user_status.dart';
import 'package:campus_api/src/model/user_role.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'admin_user_detail.g.dart';

/// AdminUserDetail
///
/// Properties:
/// * [avatarKey] 
/// * [bio] 
/// * [createdAt] 
/// * [displayName] 
/// * [email] 
/// * [emailVerified] 
/// * [id] 
/// * [lastActiveAt] 
/// * [major] 
/// * [openReportsAgainst] 
/// * [ordersCount] 
/// * [ratingCount] 
/// * [reportsAgainst] 
/// * [reputationScore] 
/// * [role] 
/// * [runsCount] 
/// * [status] 
/// * [year] 
@BuiltValue()
abstract class AdminUserDetail implements Built<AdminUserDetail, AdminUserDetailBuilder> {
  @BuiltValueField(wireName: r'avatar_key')
  String? get avatarKey;

  @BuiltValueField(wireName: r'bio')
  String? get bio;

  @BuiltValueField(wireName: r'created_at')
  DateTime get createdAt;

  @BuiltValueField(wireName: r'display_name')
  String get displayName;

  @BuiltValueField(wireName: r'email')
  String get email;

  @BuiltValueField(wireName: r'email_verified')
  bool get emailVerified;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'last_active_at')
  DateTime? get lastActiveAt;

  @BuiltValueField(wireName: r'major')
  String? get major;

  @BuiltValueField(wireName: r'open_reports_against')
  int get openReportsAgainst;

  @BuiltValueField(wireName: r'orders_count')
  int get ordersCount;

  @BuiltValueField(wireName: r'rating_count')
  int get ratingCount;

  @BuiltValueField(wireName: r'reports_against')
  int get reportsAgainst;

  @BuiltValueField(wireName: r'reputation_score')
  num get reputationScore;

  @BuiltValueField(wireName: r'role')
  UserRole get role;
  // enum roleEnum {  student,  moderator,  admin,  };

  @BuiltValueField(wireName: r'runs_count')
  int get runsCount;

  @BuiltValueField(wireName: r'status')
  UserStatus get status;
  // enum statusEnum {  active,  suspended,  banned,  };

  @BuiltValueField(wireName: r'year')
  String? get year;

  AdminUserDetail._();

  factory AdminUserDetail([void updates(AdminUserDetailBuilder b)]) = _$AdminUserDetail;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AdminUserDetailBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AdminUserDetail> get serializer => _$AdminUserDetailSerializer();
}

class _$AdminUserDetailSerializer implements PrimitiveSerializer<AdminUserDetail> {
  @override
  final Iterable<Type> types = const [AdminUserDetail, _$AdminUserDetail];

  @override
  final String wireName = r'AdminUserDetail';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AdminUserDetail object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'avatar_key';
    yield object.avatarKey == null ? null : serializers.serialize(
      object.avatarKey,
      specifiedType: const FullType.nullable(String),
    );
    yield r'bio';
    yield object.bio == null ? null : serializers.serialize(
      object.bio,
      specifiedType: const FullType.nullable(String),
    );
    yield r'created_at';
    yield serializers.serialize(
      object.createdAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'display_name';
    yield serializers.serialize(
      object.displayName,
      specifiedType: const FullType(String),
    );
    yield r'email';
    yield serializers.serialize(
      object.email,
      specifiedType: const FullType(String),
    );
    yield r'email_verified';
    yield serializers.serialize(
      object.emailVerified,
      specifiedType: const FullType(bool),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'last_active_at';
    yield object.lastActiveAt == null ? null : serializers.serialize(
      object.lastActiveAt,
      specifiedType: const FullType.nullable(DateTime),
    );
    yield r'major';
    yield object.major == null ? null : serializers.serialize(
      object.major,
      specifiedType: const FullType.nullable(String),
    );
    yield r'open_reports_against';
    yield serializers.serialize(
      object.openReportsAgainst,
      specifiedType: const FullType(int),
    );
    yield r'orders_count';
    yield serializers.serialize(
      object.ordersCount,
      specifiedType: const FullType(int),
    );
    yield r'rating_count';
    yield serializers.serialize(
      object.ratingCount,
      specifiedType: const FullType(int),
    );
    yield r'reports_against';
    yield serializers.serialize(
      object.reportsAgainst,
      specifiedType: const FullType(int),
    );
    yield r'reputation_score';
    yield serializers.serialize(
      object.reputationScore,
      specifiedType: const FullType(num),
    );
    yield r'role';
    yield serializers.serialize(
      object.role,
      specifiedType: const FullType(UserRole),
    );
    yield r'runs_count';
    yield serializers.serialize(
      object.runsCount,
      specifiedType: const FullType(int),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(UserStatus),
    );
    yield r'year';
    yield object.year == null ? null : serializers.serialize(
      object.year,
      specifiedType: const FullType.nullable(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AdminUserDetail object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AdminUserDetailBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'avatar_key':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.avatarKey = valueDes;
          break;
        case r'bio':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.bio = valueDes;
          break;
        case r'created_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.createdAt = valueDes;
          break;
        case r'display_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.displayName = valueDes;
          break;
        case r'email':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.email = valueDes;
          break;
        case r'email_verified':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.emailVerified = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'last_active_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.lastActiveAt = valueDes;
          break;
        case r'major':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.major = valueDes;
          break;
        case r'open_reports_against':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.openReportsAgainst = valueDes;
          break;
        case r'orders_count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.ordersCount = valueDes;
          break;
        case r'rating_count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.ratingCount = valueDes;
          break;
        case r'reports_against':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.reportsAgainst = valueDes;
          break;
        case r'reputation_score':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.reputationScore = valueDes;
          break;
        case r'role':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(UserRole),
          ) as UserRole;
          result.role = valueDes;
          break;
        case r'runs_count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.runsCount = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(UserStatus),
          ) as UserStatus;
          result.status = valueDes;
          break;
        case r'year':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.year = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AdminUserDetail deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AdminUserDetailBuilder();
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


