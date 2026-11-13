// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_user_detail.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AdminUserDetail extends AdminUserDetail {
  @override
  final String? avatarKey;
  @override
  final String? bio;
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
  final String? major;
  @override
  final int openReportsAgainst;
  @override
  final int ordersCount;
  @override
  final int ratingCount;
  @override
  final int reportsAgainst;
  @override
  final num reputationScore;
  @override
  final UserRole role;
  @override
  final int runsCount;
  @override
  final UserStatus status;
  @override
  final String? year;

  factory _$AdminUserDetail([void Function(AdminUserDetailBuilder)? updates]) =>
      (AdminUserDetailBuilder()..update(updates))._build();

  _$AdminUserDetail._(
      {this.avatarKey,
      this.bio,
      required this.createdAt,
      required this.displayName,
      required this.email,
      required this.emailVerified,
      required this.id,
      this.lastActiveAt,
      this.major,
      required this.openReportsAgainst,
      required this.ordersCount,
      required this.ratingCount,
      required this.reportsAgainst,
      required this.reputationScore,
      required this.role,
      required this.runsCount,
      required this.status,
      this.year})
      : super._();
  @override
  AdminUserDetail rebuild(void Function(AdminUserDetailBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AdminUserDetailBuilder toBuilder() => AdminUserDetailBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AdminUserDetail &&
        avatarKey == other.avatarKey &&
        bio == other.bio &&
        createdAt == other.createdAt &&
        displayName == other.displayName &&
        email == other.email &&
        emailVerified == other.emailVerified &&
        id == other.id &&
        lastActiveAt == other.lastActiveAt &&
        major == other.major &&
        openReportsAgainst == other.openReportsAgainst &&
        ordersCount == other.ordersCount &&
        ratingCount == other.ratingCount &&
        reportsAgainst == other.reportsAgainst &&
        reputationScore == other.reputationScore &&
        role == other.role &&
        runsCount == other.runsCount &&
        status == other.status &&
        year == other.year;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, avatarKey.hashCode);
    _$hash = $jc(_$hash, bio.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, displayName.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, emailVerified.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, lastActiveAt.hashCode);
    _$hash = $jc(_$hash, major.hashCode);
    _$hash = $jc(_$hash, openReportsAgainst.hashCode);
    _$hash = $jc(_$hash, ordersCount.hashCode);
    _$hash = $jc(_$hash, ratingCount.hashCode);
    _$hash = $jc(_$hash, reportsAgainst.hashCode);
    _$hash = $jc(_$hash, reputationScore.hashCode);
    _$hash = $jc(_$hash, role.hashCode);
    _$hash = $jc(_$hash, runsCount.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, year.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AdminUserDetail')
          ..add('avatarKey', avatarKey)
          ..add('bio', bio)
          ..add('createdAt', createdAt)
          ..add('displayName', displayName)
          ..add('email', email)
          ..add('emailVerified', emailVerified)
          ..add('id', id)
          ..add('lastActiveAt', lastActiveAt)
          ..add('major', major)
          ..add('openReportsAgainst', openReportsAgainst)
          ..add('ordersCount', ordersCount)
          ..add('ratingCount', ratingCount)
          ..add('reportsAgainst', reportsAgainst)
          ..add('reputationScore', reputationScore)
          ..add('role', role)
          ..add('runsCount', runsCount)
          ..add('status', status)
          ..add('year', year))
        .toString();
  }
}

class AdminUserDetailBuilder
    implements Builder<AdminUserDetail, AdminUserDetailBuilder> {
  _$AdminUserDetail? _$v;

  String? _avatarKey;
  String? get avatarKey => _$this._avatarKey;
  set avatarKey(String? avatarKey) => _$this._avatarKey = avatarKey;

  String? _bio;
  String? get bio => _$this._bio;
  set bio(String? bio) => _$this._bio = bio;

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

  String? _major;
  String? get major => _$this._major;
  set major(String? major) => _$this._major = major;

  int? _openReportsAgainst;
  int? get openReportsAgainst => _$this._openReportsAgainst;
  set openReportsAgainst(int? openReportsAgainst) =>
      _$this._openReportsAgainst = openReportsAgainst;

  int? _ordersCount;
  int? get ordersCount => _$this._ordersCount;
  set ordersCount(int? ordersCount) => _$this._ordersCount = ordersCount;

  int? _ratingCount;
  int? get ratingCount => _$this._ratingCount;
  set ratingCount(int? ratingCount) => _$this._ratingCount = ratingCount;

  int? _reportsAgainst;
  int? get reportsAgainst => _$this._reportsAgainst;
  set reportsAgainst(int? reportsAgainst) =>
      _$this._reportsAgainst = reportsAgainst;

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

  String? _year;
  String? get year => _$this._year;
  set year(String? year) => _$this._year = year;

  AdminUserDetailBuilder() {
    AdminUserDetail._defaults(this);
  }

  AdminUserDetailBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _avatarKey = $v.avatarKey;
      _bio = $v.bio;
      _createdAt = $v.createdAt;
      _displayName = $v.displayName;
      _email = $v.email;
      _emailVerified = $v.emailVerified;
      _id = $v.id;
      _lastActiveAt = $v.lastActiveAt;
      _major = $v.major;
      _openReportsAgainst = $v.openReportsAgainst;
      _ordersCount = $v.ordersCount;
      _ratingCount = $v.ratingCount;
      _reportsAgainst = $v.reportsAgainst;
      _reputationScore = $v.reputationScore;
      _role = $v.role;
      _runsCount = $v.runsCount;
      _status = $v.status;
      _year = $v.year;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AdminUserDetail other) {
    _$v = other as _$AdminUserDetail;
  }

  @override
  void update(void Function(AdminUserDetailBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AdminUserDetail build() => _build();

  _$AdminUserDetail _build() {
    final _$result = _$v ??
        _$AdminUserDetail._(
          avatarKey: avatarKey,
          bio: bio,
          createdAt: BuiltValueNullFieldError.checkNotNull(
              createdAt, r'AdminUserDetail', 'createdAt'),
          displayName: BuiltValueNullFieldError.checkNotNull(
              displayName, r'AdminUserDetail', 'displayName'),
          email: BuiltValueNullFieldError.checkNotNull(
              email, r'AdminUserDetail', 'email'),
          emailVerified: BuiltValueNullFieldError.checkNotNull(
              emailVerified, r'AdminUserDetail', 'emailVerified'),
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'AdminUserDetail', 'id'),
          lastActiveAt: lastActiveAt,
          major: major,
          openReportsAgainst: BuiltValueNullFieldError.checkNotNull(
              openReportsAgainst, r'AdminUserDetail', 'openReportsAgainst'),
          ordersCount: BuiltValueNullFieldError.checkNotNull(
              ordersCount, r'AdminUserDetail', 'ordersCount'),
          ratingCount: BuiltValueNullFieldError.checkNotNull(
              ratingCount, r'AdminUserDetail', 'ratingCount'),
          reportsAgainst: BuiltValueNullFieldError.checkNotNull(
              reportsAgainst, r'AdminUserDetail', 'reportsAgainst'),
          reputationScore: BuiltValueNullFieldError.checkNotNull(
              reputationScore, r'AdminUserDetail', 'reputationScore'),
          role: BuiltValueNullFieldError.checkNotNull(
              role, r'AdminUserDetail', 'role'),
          runsCount: BuiltValueNullFieldError.checkNotNull(
              runsCount, r'AdminUserDetail', 'runsCount'),
          status: BuiltValueNullFieldError.checkNotNull(
              status, r'AdminUserDetail', 'status'),
          year: year,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
