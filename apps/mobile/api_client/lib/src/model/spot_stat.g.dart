// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spot_stat.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SpotStat extends SpotStat {
  @override
  final String name;
  @override
  final int runs;

  factory _$SpotStat([void Function(SpotStatBuilder)? updates]) =>
      (SpotStatBuilder()..update(updates))._build();

  _$SpotStat._({required this.name, required this.runs}) : super._();
  @override
  SpotStat rebuild(void Function(SpotStatBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SpotStatBuilder toBuilder() => SpotStatBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SpotStat && name == other.name && runs == other.runs;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, runs.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SpotStat')
          ..add('name', name)
          ..add('runs', runs))
        .toString();
  }
}

class SpotStatBuilder implements Builder<SpotStat, SpotStatBuilder> {
  _$SpotStat? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  int? _runs;
  int? get runs => _$this._runs;
  set runs(int? runs) => _$this._runs = runs;

  SpotStatBuilder() {
    SpotStat._defaults(this);
  }

  SpotStatBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _runs = $v.runs;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SpotStat other) {
    _$v = other as _$SpotStat;
  }

  @override
  void update(void Function(SpotStatBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SpotStat build() => _build();

  _$SpotStat _build() {
    final _$result = _$v ??
        _$SpotStat._(
          name:
              BuiltValueNullFieldError.checkNotNull(name, r'SpotStat', 'name'),
          runs:
              BuiltValueNullFieldError.checkNotNull(runs, r'SpotStat', 'runs'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
