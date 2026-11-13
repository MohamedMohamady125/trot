// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'by_kind_inner_value.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ByKindInnerValue extends ByKindInnerValue {
  @override
  final AnyOf anyOf;

  factory _$ByKindInnerValue(
          [void Function(ByKindInnerValueBuilder)? updates]) =>
      (ByKindInnerValueBuilder()..update(updates))._build();

  _$ByKindInnerValue._({required this.anyOf}) : super._();
  @override
  ByKindInnerValue rebuild(void Function(ByKindInnerValueBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ByKindInnerValueBuilder toBuilder() =>
      ByKindInnerValueBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ByKindInnerValue && anyOf == other.anyOf;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, anyOf.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ByKindInnerValue')
          ..add('anyOf', anyOf))
        .toString();
  }
}

class ByKindInnerValueBuilder
    implements Builder<ByKindInnerValue, ByKindInnerValueBuilder> {
  _$ByKindInnerValue? _$v;

  AnyOf? _anyOf;
  AnyOf? get anyOf => _$this._anyOf;
  set anyOf(AnyOf? anyOf) => _$this._anyOf = anyOf;

  ByKindInnerValueBuilder() {
    ByKindInnerValue._defaults(this);
  }

  ByKindInnerValueBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _anyOf = $v.anyOf;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ByKindInnerValue other) {
    _$v = other as _$ByKindInnerValue;
  }

  @override
  void update(void Function(ByKindInnerValueBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ByKindInnerValue build() => _build();

  _$ByKindInnerValue _build() {
    final _$result = _$v ??
        _$ByKindInnerValue._(
          anyOf: BuiltValueNullFieldError.checkNotNull(
              anyOf, r'ByKindInnerValue', 'anyOf'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
