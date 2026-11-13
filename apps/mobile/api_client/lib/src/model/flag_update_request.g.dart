// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'flag_update_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$FlagUpdateRequest extends FlagUpdateRequest {
  @override
  final bool? enabled;
  @override
  final int? rolloutPercent;

  factory _$FlagUpdateRequest(
          [void Function(FlagUpdateRequestBuilder)? updates]) =>
      (FlagUpdateRequestBuilder()..update(updates))._build();

  _$FlagUpdateRequest._({this.enabled, this.rolloutPercent}) : super._();
  @override
  FlagUpdateRequest rebuild(void Function(FlagUpdateRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  FlagUpdateRequestBuilder toBuilder() =>
      FlagUpdateRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is FlagUpdateRequest &&
        enabled == other.enabled &&
        rolloutPercent == other.rolloutPercent;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, enabled.hashCode);
    _$hash = $jc(_$hash, rolloutPercent.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'FlagUpdateRequest')
          ..add('enabled', enabled)
          ..add('rolloutPercent', rolloutPercent))
        .toString();
  }
}

class FlagUpdateRequestBuilder
    implements Builder<FlagUpdateRequest, FlagUpdateRequestBuilder> {
  _$FlagUpdateRequest? _$v;

  bool? _enabled;
  bool? get enabled => _$this._enabled;
  set enabled(bool? enabled) => _$this._enabled = enabled;

  int? _rolloutPercent;
  int? get rolloutPercent => _$this._rolloutPercent;
  set rolloutPercent(int? rolloutPercent) =>
      _$this._rolloutPercent = rolloutPercent;

  FlagUpdateRequestBuilder() {
    FlagUpdateRequest._defaults(this);
  }

  FlagUpdateRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _enabled = $v.enabled;
      _rolloutPercent = $v.rolloutPercent;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(FlagUpdateRequest other) {
    _$v = other as _$FlagUpdateRequest;
  }

  @override
  void update(void Function(FlagUpdateRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  FlagUpdateRequest build() => _build();

  _$FlagUpdateRequest _build() {
    final _$result = _$v ??
        _$FlagUpdateRequest._(
          enabled: enabled,
          rolloutPercent: rolloutPercent,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
