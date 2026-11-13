// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'heatmap_cell.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$HeatmapCell extends HeatmapCell {
  @override
  final int count;
  @override
  final int dow;
  @override
  final int hour;

  factory _$HeatmapCell([void Function(HeatmapCellBuilder)? updates]) =>
      (HeatmapCellBuilder()..update(updates))._build();

  _$HeatmapCell._({required this.count, required this.dow, required this.hour})
      : super._();
  @override
  HeatmapCell rebuild(void Function(HeatmapCellBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  HeatmapCellBuilder toBuilder() => HeatmapCellBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is HeatmapCell &&
        count == other.count &&
        dow == other.dow &&
        hour == other.hour;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, count.hashCode);
    _$hash = $jc(_$hash, dow.hashCode);
    _$hash = $jc(_$hash, hour.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'HeatmapCell')
          ..add('count', count)
          ..add('dow', dow)
          ..add('hour', hour))
        .toString();
  }
}

class HeatmapCellBuilder implements Builder<HeatmapCell, HeatmapCellBuilder> {
  _$HeatmapCell? _$v;

  int? _count;
  int? get count => _$this._count;
  set count(int? count) => _$this._count = count;

  int? _dow;
  int? get dow => _$this._dow;
  set dow(int? dow) => _$this._dow = dow;

  int? _hour;
  int? get hour => _$this._hour;
  set hour(int? hour) => _$this._hour = hour;

  HeatmapCellBuilder() {
    HeatmapCell._defaults(this);
  }

  HeatmapCellBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _count = $v.count;
      _dow = $v.dow;
      _hour = $v.hour;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(HeatmapCell other) {
    _$v = other as _$HeatmapCell;
  }

  @override
  void update(void Function(HeatmapCellBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  HeatmapCell build() => _build();

  _$HeatmapCell _build() {
    final _$result = _$v ??
        _$HeatmapCell._(
          count: BuiltValueNullFieldError.checkNotNull(
              count, r'HeatmapCell', 'count'),
          dow:
              BuiltValueNullFieldError.checkNotNull(dow, r'HeatmapCell', 'dow'),
          hour: BuiltValueNullFieldError.checkNotNull(
              hour, r'HeatmapCell', 'hour'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
