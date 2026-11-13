// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'status_count.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$StatusCount extends StatusCount {
  @override
  final int count;
  @override
  final String status;

  factory _$StatusCount([void Function(StatusCountBuilder)? updates]) =>
      (StatusCountBuilder()..update(updates))._build();

  _$StatusCount._({required this.count, required this.status}) : super._();
  @override
  StatusCount rebuild(void Function(StatusCountBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  StatusCountBuilder toBuilder() => StatusCountBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is StatusCount &&
        count == other.count &&
        status == other.status;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, count.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'StatusCount')
          ..add('count', count)
          ..add('status', status))
        .toString();
  }
}

class StatusCountBuilder implements Builder<StatusCount, StatusCountBuilder> {
  _$StatusCount? _$v;

  int? _count;
  int? get count => _$this._count;
  set count(int? count) => _$this._count = count;

  String? _status;
  String? get status => _$this._status;
  set status(String? status) => _$this._status = status;

  StatusCountBuilder() {
    StatusCount._defaults(this);
  }

  StatusCountBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _count = $v.count;
      _status = $v.status;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(StatusCount other) {
    _$v = other as _$StatusCount;
  }

  @override
  void update(void Function(StatusCountBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  StatusCount build() => _build();

  _$StatusCount _build() {
    final _$result = _$v ??
        _$StatusCount._(
          count: BuiltValueNullFieldError.checkNotNull(
              count, r'StatusCount', 'count'),
          status: BuiltValueNullFieldError.checkNotNull(
              status, r'StatusCount', 'status'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
