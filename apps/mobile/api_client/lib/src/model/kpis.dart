//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'kpis.g.dart';

/// KPIs
///
/// Properties:
/// * [activeRuns] 
/// * [avgRating] 
/// * [completionRate] 
/// * [newUsersToday] 
/// * [newUsersWeek] 
/// * [noShowRate] 
/// * [openReports] 
/// * [ordersToday] 
/// * [ordersYesterday] 
/// * [runsToday] 
/// * [runsYesterday] 
/// * [totalRatings] 
/// * [totalUsers] 
@BuiltValue()
abstract class KPIs implements Built<KPIs, KPIsBuilder> {
  @BuiltValueField(wireName: r'active_runs')
  int get activeRuns;

  @BuiltValueField(wireName: r'avg_rating')
  num get avgRating;

  @BuiltValueField(wireName: r'completion_rate')
  num get completionRate;

  @BuiltValueField(wireName: r'new_users_today')
  int get newUsersToday;

  @BuiltValueField(wireName: r'new_users_week')
  int get newUsersWeek;

  @BuiltValueField(wireName: r'no_show_rate')
  num get noShowRate;

  @BuiltValueField(wireName: r'open_reports')
  int get openReports;

  @BuiltValueField(wireName: r'orders_today')
  int get ordersToday;

  @BuiltValueField(wireName: r'orders_yesterday')
  int get ordersYesterday;

  @BuiltValueField(wireName: r'runs_today')
  int get runsToday;

  @BuiltValueField(wireName: r'runs_yesterday')
  int get runsYesterday;

  @BuiltValueField(wireName: r'total_ratings')
  int get totalRatings;

  @BuiltValueField(wireName: r'total_users')
  int get totalUsers;

  KPIs._();

  factory KPIs([void updates(KPIsBuilder b)]) = _$KPIs;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(KPIsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<KPIs> get serializer => _$KPIsSerializer();
}

class _$KPIsSerializer implements PrimitiveSerializer<KPIs> {
  @override
  final Iterable<Type> types = const [KPIs, _$KPIs];

  @override
  final String wireName = r'KPIs';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    KPIs object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'active_runs';
    yield serializers.serialize(
      object.activeRuns,
      specifiedType: const FullType(int),
    );
    yield r'avg_rating';
    yield serializers.serialize(
      object.avgRating,
      specifiedType: const FullType(num),
    );
    yield r'completion_rate';
    yield serializers.serialize(
      object.completionRate,
      specifiedType: const FullType(num),
    );
    yield r'new_users_today';
    yield serializers.serialize(
      object.newUsersToday,
      specifiedType: const FullType(int),
    );
    yield r'new_users_week';
    yield serializers.serialize(
      object.newUsersWeek,
      specifiedType: const FullType(int),
    );
    yield r'no_show_rate';
    yield serializers.serialize(
      object.noShowRate,
      specifiedType: const FullType(num),
    );
    yield r'open_reports';
    yield serializers.serialize(
      object.openReports,
      specifiedType: const FullType(int),
    );
    yield r'orders_today';
    yield serializers.serialize(
      object.ordersToday,
      specifiedType: const FullType(int),
    );
    yield r'orders_yesterday';
    yield serializers.serialize(
      object.ordersYesterday,
      specifiedType: const FullType(int),
    );
    yield r'runs_today';
    yield serializers.serialize(
      object.runsToday,
      specifiedType: const FullType(int),
    );
    yield r'runs_yesterday';
    yield serializers.serialize(
      object.runsYesterday,
      specifiedType: const FullType(int),
    );
    yield r'total_ratings';
    yield serializers.serialize(
      object.totalRatings,
      specifiedType: const FullType(int),
    );
    yield r'total_users';
    yield serializers.serialize(
      object.totalUsers,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    KPIs object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required KPIsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'active_runs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.activeRuns = valueDes;
          break;
        case r'avg_rating':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.avgRating = valueDes;
          break;
        case r'completion_rate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.completionRate = valueDes;
          break;
        case r'new_users_today':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.newUsersToday = valueDes;
          break;
        case r'new_users_week':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.newUsersWeek = valueDes;
          break;
        case r'no_show_rate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.noShowRate = valueDes;
          break;
        case r'open_reports':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.openReports = valueDes;
          break;
        case r'orders_today':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.ordersToday = valueDes;
          break;
        case r'orders_yesterday':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.ordersYesterday = valueDes;
          break;
        case r'runs_today':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.runsToday = valueDes;
          break;
        case r'runs_yesterday':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.runsYesterday = valueDes;
          break;
        case r'total_ratings':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.totalRatings = valueDes;
          break;
        case r'total_users':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.totalUsers = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  KPIs deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = KPIsBuilder();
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


