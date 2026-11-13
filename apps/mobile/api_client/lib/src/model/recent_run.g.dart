// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recent_run.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RecentRun extends RecentRun {
  @override
  final int feeCents;
  @override
  final String leavingAt;
  @override
  final int orders;
  @override
  final String postedAgo;
  @override
  final String runner;
  @override
  final String spot;
  @override
  final String status;

  factory _$RecentRun([void Function(RecentRunBuilder)? updates]) =>
      (RecentRunBuilder()..update(updates))._build();

  _$RecentRun._(
      {required this.feeCents,
      required this.leavingAt,
      required this.orders,
      required this.postedAgo,
      required this.runner,
      required this.spot,
      required this.status})
      : super._();
  @override
  RecentRun rebuild(void Function(RecentRunBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RecentRunBuilder toBuilder() => RecentRunBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RecentRun &&
        feeCents == other.feeCents &&
        leavingAt == other.leavingAt &&
        orders == other.orders &&
        postedAgo == other.postedAgo &&
        runner == other.runner &&
        spot == other.spot &&
        status == other.status;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, feeCents.hashCode);
    _$hash = $jc(_$hash, leavingAt.hashCode);
    _$hash = $jc(_$hash, orders.hashCode);
    _$hash = $jc(_$hash, postedAgo.hashCode);
    _$hash = $jc(_$hash, runner.hashCode);
    _$hash = $jc(_$hash, spot.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RecentRun')
          ..add('feeCents', feeCents)
          ..add('leavingAt', leavingAt)
          ..add('orders', orders)
          ..add('postedAgo', postedAgo)
          ..add('runner', runner)
          ..add('spot', spot)
          ..add('status', status))
        .toString();
  }
}

class RecentRunBuilder implements Builder<RecentRun, RecentRunBuilder> {
  _$RecentRun? _$v;

  int? _feeCents;
  int? get feeCents => _$this._feeCents;
  set feeCents(int? feeCents) => _$this._feeCents = feeCents;

  String? _leavingAt;
  String? get leavingAt => _$this._leavingAt;
  set leavingAt(String? leavingAt) => _$this._leavingAt = leavingAt;

  int? _orders;
  int? get orders => _$this._orders;
  set orders(int? orders) => _$this._orders = orders;

  String? _postedAgo;
  String? get postedAgo => _$this._postedAgo;
  set postedAgo(String? postedAgo) => _$this._postedAgo = postedAgo;

  String? _runner;
  String? get runner => _$this._runner;
  set runner(String? runner) => _$this._runner = runner;

  String? _spot;
  String? get spot => _$this._spot;
  set spot(String? spot) => _$this._spot = spot;

  String? _status;
  String? get status => _$this._status;
  set status(String? status) => _$this._status = status;

  RecentRunBuilder() {
    RecentRun._defaults(this);
  }

  RecentRunBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _feeCents = $v.feeCents;
      _leavingAt = $v.leavingAt;
      _orders = $v.orders;
      _postedAgo = $v.postedAgo;
      _runner = $v.runner;
      _spot = $v.spot;
      _status = $v.status;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RecentRun other) {
    _$v = other as _$RecentRun;
  }

  @override
  void update(void Function(RecentRunBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RecentRun build() => _build();

  _$RecentRun _build() {
    final _$result = _$v ??
        _$RecentRun._(
          feeCents: BuiltValueNullFieldError.checkNotNull(
              feeCents, r'RecentRun', 'feeCents'),
          leavingAt: BuiltValueNullFieldError.checkNotNull(
              leavingAt, r'RecentRun', 'leavingAt'),
          orders: BuiltValueNullFieldError.checkNotNull(
              orders, r'RecentRun', 'orders'),
          postedAgo: BuiltValueNullFieldError.checkNotNull(
              postedAgo, r'RecentRun', 'postedAgo'),
          runner: BuiltValueNullFieldError.checkNotNull(
              runner, r'RecentRun', 'runner'),
          spot:
              BuiltValueNullFieldError.checkNotNull(spot, r'RecentRun', 'spot'),
          status: BuiltValueNullFieldError.checkNotNull(
              status, r'RecentRun', 'status'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
