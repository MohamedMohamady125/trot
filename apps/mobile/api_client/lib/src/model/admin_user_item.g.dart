// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_user_item.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AdminUserItem extends AdminUserItem {
  @override
  final DateTime createdAt;
  @override
  final String displayName;
  @override
  final String email;
  @override
  final bool emailVerified;
  @override
  final String id;
  @override
  final DateTime? lastActiveAt;
  @override
  final int ordersCount;
  @override
  final int ratingCount;
  @override
  final num reputationScore;
  @override
  final UserRole role;
  @override
  final int runsCount;
  @override
  final UserStatus status;

  factory _$AdminUserItem([void Function(AdminUserItemBuilder)? updates]) =>
      (AdminUserItemBuilder()..update(updates))._build();

  _$AdminUserItem._(
      {required this.createdAt,
      required this.displayName,
      required this.email,
      required this.emailVerified,
      required this.id,
      this.lastActiveAt,
      required this.ordersCount,
      required this.ratingCount,
      required this.reputationScore,
      required this.role,
      required this.runsCount,
      required this.status})
      : super._();
  @override
  AdminUserItem rebuild(void Function(AdminUserItemBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AdminUserItemBuilder toBuilder() => AdminUserItemBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AdminUserItem &&
        createdAt == other.createdAt &&
        displayName == other.displayName &&
        email == other.email &&
        emailVerified == other.emailVerified &&
        id == other.id &&
        lastActiveAt == other.lastActiveAt &&
        ordersCount == other.ordersCount &&
        ratingCount == other.ratingCount &&
        reputationScore == other.reputationScore &&
        role == other.role &&
        runsCount == other.runsCount &&
        status == other.status;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, displayName.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, emailVerified.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, lastActiveAt.hashCode);
    _$hash = $jc(_$hash, ordersCount.hashCode);
    _$hash = $jc(_$hash, ratingCount.hashCode);
    _$hash = $jc(_$hash, reputationScore.hashCode);
    _$hash = $jc(_$hash, role.hashCode);
    _$hash = $jc(_$hash, runsCount.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AdminUserItem')
          ..add('createdAt', createdAt)
          ..add('displayName', displayName)
          ..add('email', email)
          ..add('emailVerified', emailVerified)
          ..add('id', id)
          ..add('lastActiveAt', lastActiveAt)
          ..add('ordersCount', ordersCount)
          ..add('ratingCount', ratingCount)
          ..add('reputationScore', reputationScore)
          ..add('role', role)
          ..add('runsCount', runsCount)
          ..add('status', status))
        .toString();
  }
}

class AdminUserItemBuilder
    implements Builder<AdminUserItem, AdminUserItemBuilder> {
  _$AdminUserItem? _$v;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  String? _displayName;
  String? get displayName => _$this._displayName;
  set displayName(String? displayName) => _$this._displayName = displayName;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  bool? _emailVerified;
  bool? get emailVerified => _$this._emailVerified;
  set emailVerified(bool? emailVerified) =>
      _$this._emailVerified = emailVerified;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  DateTime? _lastActiveAt;
  DateTime? get lastActiveAt => _$this._lastActiveAt;
  set lastActiveAt(DateTime? lastActiveAt) =>
      _$this._lastActiveAt = lastActiveAt;

  int? _ordersCount;
  int? get ordersCount => _$this._ordersCount;
  set ordersCount(int? ordersCount) => _$this._ordersCount = ordersCount;

  int? _ratingCount;
  int? get ratingCount => _$this._ratingCount;
  set ratingCount(int? ratingCount) => _$this._ratingCount = ratingCount;

  num? _reputationScore;
  num? get reputationScore => _$this._reputationScore;
  set reputationScore(num? reputationScore) =>
      _$this._reputationScore = reputationScore;

  UserRole? _role;
  UserRole? get role => _$this._role;
  set role(UserRole? role) => _$this._role = role;

  int? _runsCount;
  int? get runsCount => _$this._runsCount;
  set runsCount(int? runsCount) => _$this._runsCount = runsCount;

  UserStatus? _status;
  UserStatus? get status => _$this._status;
  set status(UserStatus? status) => _$this._status = status;

  AdminUserItemBuilder() {
    AdminUserItem._defaults(this);
  }

  AdminUserItemBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _displayName = $v.displayName;
      _email = $v.email;
      _emailVerified = $v.emailVerified;
      _id = $v.id;
      _lastActiveAt = $v.lastActiveAt;
      _ordersCount = $v.ordersCount;
      _ratingCount = $v.ratingCount;
      _reputationScore = $v.reputationScore;
      _role = $v.role;
      _runsCount = $v.runsCount;
      _status = $v.status;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AdminUserItem other) {
    _$v = other as _$AdminUserItem;
  }

  @override
  void update(void Function(AdminUserItemBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AdminUserItem build() => _build();

  _$AdminUserItem _build() {
    final _$result = _$v ??
        _$AdminUserItem._(
          createdAt: BuiltValueNullFieldError.checkNotNull(
              createdAt, r'AdminUserItem', 'createdAt'),
          displayName: BuiltValueNullFieldError.checkNotNull(
              displayName, r'AdminUserItem', 'displayName'),
          email: BuiltValueNullFieldError.checkNotNull(
              email, r'AdminUserItem', 'email'),
          emailVerified: BuiltValueNullFieldError.checkNotNull(
              emailVerified, r'AdminUserItem', 'emailVerified'),
          id: BuiltValueNullFieldError.checkNotNull(id, r'AdminUserItem', 'id'),
          lastActiveAt: lastActiveAt,
          ordersCount: BuiltValueNullFieldError.checkNotNull(
              ordersCount, r'AdminUserItem', 'ordersCount'),
          ratingCount: BuiltValueNullFieldError.checkNotNull(
              ratingCount, r'AdminUserItem', 'ratingCount'),
          reputationScore: BuiltValueNullFieldError.checkNotNull(
              reputationScore, r'AdminUserItem', 'reputationScore'),
          role: BuiltValueNullFieldError.checkNotNull(
              role, r'AdminUserItem', 'role'),
          runsCount: BuiltValueNullFieldError.checkNotNull(
              runsCount, r'AdminUserItem', 'runsCount'),
          status: BuiltValueNullFieldError.checkNotNull(
              status, r'AdminUserItem', 'status'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
