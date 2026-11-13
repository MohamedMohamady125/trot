// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kpis.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$KPIs extends KPIs {
  @override
  final int activeRuns;
  @override
  final num avgRating;
  @override
  final num completionRate;
  @override
  final int newUsersToday;
  @override
  final int newUsersWeek;
  @override
  final num noShowRate;
  @override
  final int openReports;
  @override
  final int ordersToday;
  @override
  final int ordersYesterday;
  @override
  final int runsToday;
  @override
  final int runsYesterday;
  @override
  final int totalRatings;
  @override
  final int totalUsers;

  factory _$KPIs([void Function(KPIsBuilder)? updates]) =>
      (KPIsBuilder()..update(updates))._build();

  _$KPIs._(
      {required this.activeRuns,
      required this.avgRating,
      required this.completionRate,
      required this.newUsersToday,
      required this.newUsersWeek,
      required this.noShowRate,
      required this.openReports,
      required this.ordersToday,
      required this.ordersYesterday,
      required this.runsToday,
      required this.runsYesterday,
      required this.totalRatings,
      required this.totalUsers})
      : super._();
  @override
  KPIs rebuild(void Function(KPIsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  KPIsBuilder toBuilder() => KPIsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is KPIs &&
        activeRuns == other.activeRuns &&
        avgRating == other.avgRating &&
        completionRate == other.completionRate &&
        newUsersToday == other.newUsersToday &&
        newUsersWeek == other.newUsersWeek &&
        noShowRate == other.noShowRate &&
        openReports == other.openReports &&
        ordersToday == other.ordersToday &&
        ordersYesterday == other.ordersYesterday &&
        runsToday == other.runsToday &&
        runsYesterday == other.runsYesterday &&
        totalRatings == other.totalRatings &&
        totalUsers == other.totalUsers;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, activeRuns.hashCode);
    _$hash = $jc(_$hash, avgRating.hashCode);
    _$hash = $jc(_$hash, completionRate.hashCode);
    _$hash = $jc(_$hash, newUsersToday.hashCode);
    _$hash = $jc(_$hash, newUsersWeek.hashCode);
    _$hash = $jc(_$hash, noShowRate.hashCode);
    _$hash = $jc(_$hash, openReports.hashCode);
    _$hash = $jc(_$hash, ordersToday.hashCode);
    _$hash = $jc(_$hash, ordersYesterday.hashCode);
    _$hash = $jc(_$hash, runsToday.hashCode);
    _$hash = $jc(_$hash, runsYesterday.hashCode);
    _$hash = $jc(_$hash, totalRatings.hashCode);
    _$hash = $jc(_$hash, totalUsers.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'KPIs')
          ..add('activeRuns', activeRuns)
          ..add('avgRating', avgRating)
          ..add('completionRate', completionRate)
          ..add('newUsersToday', newUsersToday)
          ..add('newUsersWeek', newUsersWeek)
          ..add('noShowRate', noShowRate)
          ..add('openReports', openReports)
          ..add('ordersToday', ordersToday)
          ..add('ordersYesterday', ordersYesterday)
          ..add('runsToday', runsToday)
          ..add('runsYesterday', runsYesterday)
          ..add('totalRatings', totalRatings)
          ..add('totalUsers', totalUsers))
        .toString();
  }
}

class KPIsBuilder implements Builder<KPIs, KPIsBuilder> {
  _$KPIs? _$v;

  int? _activeRuns;
  int? get activeRuns => _$this._activeRuns;
  set activeRuns(int? activeRuns) => _$this._activeRuns = activeRuns;

  num? _avgRating;
  num? get avgRating => _$this._avgRating;
  set avgRating(num? avgRating) => _$this._avgRating = avgRating;

  num? _completionRate;
  num? get completionRate => _$this._completionRate;
  set completionRate(num? completionRate) =>
      _$this._completionRate = completionRate;

  int? _newUsersToday;
  int? get newUsersToday => _$this._newUsersToday;
  set newUsersToday(int? newUsersToday) =>
      _$this._newUsersToday = newUsersToday;

  int? _newUsersWeek;
  int? get newUsersWeek => _$this._newUsersWeek;
  set newUsersWeek(int? newUsersWeek) => _$this._newUsersWeek = newUsersWeek;

  num? _noShowRate;
  num? get noShowRate => _$this._noShowRate;
  set noShowRate(num? noShowRate) => _$this._noShowRate = noShowRate;

  int? _openReports;
  int? get openReports => _$this._openReports;
  set openReports(int? openReports) => _$this._openReports = openReports;

  int? _ordersToday;
  int? get ordersToday => _$this._ordersToday;
  set ordersToday(int? ordersToday) => _$this._ordersToday = ordersToday;

  int? _ordersYesterday;
  int? get ordersYesterday => _$this._ordersYesterday;
  set ordersYesterday(int? ordersYesterday) =>
      _$this._ordersYesterday = ordersYesterday;

  int? _runsToday;
  int? get runsToday => _$this._runsToday;
  set runsToday(int? runsToday) => _$this._runsToday = runsToday;

  int? _runsYesterday;
  int? get runsYesterday => _$this._runsYesterday;
  set runsYesterday(int? runsYesterday) =>
      _$this._runsYesterday = runsYesterday;

  int? _totalRatings;
  int? get totalRatings => _$this._totalRatings;
  set totalRatings(int? totalRatings) => _$this._totalRatings = totalRatings;

  int? _totalUsers;
  int? get totalUsers => _$this._totalUsers;
  set totalUsers(int? totalUsers) => _$this._totalUsers = totalUsers;

  KPIsBuilder() {
    KPIs._defaults(this);
  }

  KPIsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _activeRuns = $v.activeRuns;
      _avgRating = $v.avgRating;
      _completionRate = $v.completionRate;
      _newUsersToday = $v.newUsersToday;
      _newUsersWeek = $v.newUsersWeek;
      _noShowRate = $v.noShowRate;
      _openReports = $v.openReports;
      _ordersToday = $v.ordersToday;
      _ordersYesterday = $v.ordersYesterday;
      _runsToday = $v.runsToday;
      _runsYesterday = $v.runsYesterday;
      _totalRatings = $v.totalRatings;
      _totalUsers = $v.totalUsers;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(KPIs other) {
    _$v = other as _$KPIs;
  }

  @override
  void update(void Function(KPIsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  KPIs build() => _build();

  _$KPIs _build() {
    final _$result = _$v ??
        _$KPIs._(
          activeRuns: BuiltValueNullFieldError.checkNotNull(
              activeRuns, r'KPIs', 'activeRuns'),
          avgRating: BuiltValueNullFieldError.checkNotNull(
              avgRating, r'KPIs', 'avgRating'),
          completionRate: BuiltValueNullFieldError.checkNotNull(
              completionRate, r'KPIs', 'completionRate'),
          newUsersToday: BuiltValueNullFieldError.checkNotNull(
              newUsersToday, r'KPIs', 'newUsersToday'),
          newUsersWeek: BuiltValueNullFieldError.checkNotNull(
              newUsersWeek, r'KPIs', 'newUsersWeek'),
          noShowRate: BuiltValueNullFieldError.checkNotNull(
              noShowRate, r'KPIs', 'noShowRate'),
          openReports: BuiltValueNullFieldError.checkNotNull(
              openReports, r'KPIs', 'openReports'),
          ordersToday: BuiltValueNullFieldError.checkNotNull(
              ordersToday, r'KPIs', 'ordersToday'),
          ordersYesterday: BuiltValueNullFieldError.checkNotNull(
              ordersYesterday, r'KPIs', 'ordersYesterday'),
          runsToday: BuiltValueNullFieldError.checkNotNull(
              runsToday, r'KPIs', 'runsToday'),
          runsYesterday: BuiltValueNullFieldError.checkNotNull(
              runsYesterday, r'KPIs', 'runsYesterday'),
          totalRatings: BuiltValueNullFieldError.checkNotNull(
              totalRatings, r'KPIs', 'totalRatings'),
          totalUsers: BuiltValueNullFieldError.checkNotNull(
              totalUsers, r'KPIs', 'totalUsers'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
