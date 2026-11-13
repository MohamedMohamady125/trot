// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'time_series_point.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TimeSeriesPoint extends TimeSeriesPoint {
  @override
  final String date;
  @override
  final int value;

  factory _$TimeSeriesPoint([void Function(TimeSeriesPointBuilder)? updates]) =>
      (TimeSeriesPointBuilder()..update(updates))._build();

  _$TimeSeriesPoint._({required this.date, required this.value}) : super._();
  @override
  TimeSeriesPoint rebuild(void Function(TimeSeriesPointBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TimeSeriesPointBuilder toBuilder() => TimeSeriesPointBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TimeSeriesPoint &&
        date == other.date &&
        value == other.value;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, date.hashCode);
    _$hash = $jc(_$hash, value.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TimeSeriesPoint')
          ..add('date', date)
          ..add('value', value))
        .toString();
  }
}

class TimeSeriesPointBuilder
    implements Builder<TimeSeriesPoint, TimeSeriesPointBuilder> {
  _$TimeSeriesPoint? _$v;

  String? _date;
  String? get date => _$this._date;
  set date(String? date) => _$this._date = date;

  int? _value;
  int? get value => _$this._value;
  set value(int? value) => _$this._value = value;

  TimeSeriesPointBuilder() {
    TimeSeriesPoint._defaults(this);
  }

  TimeSeriesPointBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _date = $v.date;
      _value = $v.value;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TimeSeriesPoint other) {
    _$v = other as _$TimeSeriesPoint;
  }

  @override
  void update(void Function(TimeSeriesPointBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TimeSeriesPoint build() => _build();

  _$TimeSeriesPoint _build() {
    final _$result = _$v ??
        _$TimeSeriesPoint._(
          date: BuiltValueNullFieldError.checkNotNull(
              date, r'TimeSeriesPoint', 'date'),
          value: BuiltValueNullFieldError.checkNotNull(
              value, r'TimeSeriesPoint', 'value'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
