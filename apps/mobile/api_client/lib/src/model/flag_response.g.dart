// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'flag_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$FlagResponse extends FlagResponse {
  @override
  final bool enabled;
  @override
  final String key;
  @override
  final int rolloutPercent;

  factory _$FlagResponse([void Function(FlagResponseBuilder)? updates]) =>
      (FlagResponseBuilder()..update(updates))._build();

  _$FlagResponse._(
      {required this.enabled, required this.key, required this.rolloutPercent})
      : super._();
  @override
  FlagResponse rebuild(void Function(FlagResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  FlagResponseBuilder toBuilder() => FlagResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is FlagResponse &&
        enabled == other.enabled &&
        key == other.key &&
        rolloutPercent == other.rolloutPercent;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, enabled.hashCode);
    _$hash = $jc(_$hash, key.hashCode);
    _$hash = $jc(_$hash, rolloutPercent.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'FlagResponse')
          ..add('enabled', enabled)
          ..add('key', key)
          ..add('rolloutPercent', rolloutPercent))
        .toString();
  }
}

class FlagResponseBuilder
    implements Builder<FlagResponse, FlagResponseBuilder> {
  _$FlagResponse? _$v;

  bool? _enabled;
  bool? get enabled => _$this._enabled;
  set enabled(bool? enabled) => _$this._enabled = enabled;

  String? _key;
  String? get key => _$this._key;
  set key(String? key) => _$this._key = key;

  int? _rolloutPercent;
  int? get rolloutPercent => _$this._rolloutPercent;
  set rolloutPercent(int? rolloutPercent) =>
      _$this._rolloutPercent = rolloutPercent;

  FlagResponseBuilder() {
    FlagResponse._defaults(this);
  }

  FlagResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _enabled = $v.enabled;
      _key = $v.key;
      _rolloutPercent = $v.rolloutPercent;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(FlagResponse other) {
    _$v = other as _$FlagResponse;
  }

  @override
  void update(void Function(FlagResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  FlagResponse build() => _build();

  _$FlagResponse _build() {
    final _$result = _$v ??
        _$FlagResponse._(
          enabled: BuiltValueNullFieldError.checkNotNull(
              enabled, r'FlagResponse', 'enabled'),
          key: BuiltValueNullFieldError.checkNotNull(
              key, r'FlagResponse', 'key'),
          rolloutPercent: BuiltValueNullFieldError.checkNotNull(
              rolloutPercent, r'FlagResponse', 'rolloutPercent'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
