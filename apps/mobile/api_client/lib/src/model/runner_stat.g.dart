// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'runner_stat.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RunnerStat extends RunnerStat {
  @override
  final num avgRating;
  @override
  final String name;
  @override
  final int runs;

  factory _$RunnerStat([void Function(RunnerStatBuilder)? updates]) =>
      (RunnerStatBuilder()..update(updates))._build();

  _$RunnerStat._(
      {required this.avgRating, required this.name, required this.runs})
      : super._();
  @override
  RunnerStat rebuild(void Function(RunnerStatBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RunnerStatBuilder toBuilder() => RunnerStatBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RunnerStat &&
        avgRating == other.avgRating &&
        name == other.name &&
        runs == other.runs;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, avgRating.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, runs.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RunnerStat')
          ..add('avgRating', avgRating)
          ..add('name', name)
          ..add('runs', runs))
        .toString();
  }
}

class RunnerStatBuilder implements Builder<RunnerStat, RunnerStatBuilder> {
  _$RunnerStat? _$v;

  num? _avgRating;
  num? get avgRating => _$this._avgRating;
  set avgRating(num? avgRating) => _$this._avgRating = avgRating;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  int? _runs;
  int? get runs => _$this._runs;
  set runs(int? runs) => _$this._runs = runs;

  RunnerStatBuilder() {
    RunnerStat._defaults(this);
  }

  RunnerStatBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _avgRating = $v.avgRating;
      _name = $v.name;
      _runs = $v.runs;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RunnerStat other) {
    _$v = other as _$RunnerStat;
  }

  @override
  void update(void Function(RunnerStatBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RunnerStat build() => _build();

  _$RunnerStat _build() {
    final _$result = _$v ??
        _$RunnerStat._(
          avgRating: BuiltValueNullFieldError.checkNotNull(
              avgRating, r'RunnerStat', 'avgRating'),
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'RunnerStat', 'name'),
          runs: BuiltValueNullFieldError.checkNotNull(
              runs, r'RunnerStat', 'runs'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
