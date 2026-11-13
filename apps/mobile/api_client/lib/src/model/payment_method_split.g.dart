// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_method_split.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PaymentMethodSplit extends PaymentMethodSplit {
  @override
  final int count;
  @override
  final String method;

  factory _$PaymentMethodSplit(
          [void Function(PaymentMethodSplitBuilder)? updates]) =>
      (PaymentMethodSplitBuilder()..update(updates))._build();

  _$PaymentMethodSplit._({required this.count, required this.method})
      : super._();
  @override
  PaymentMethodSplit rebuild(
          void Function(PaymentMethodSplitBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PaymentMethodSplitBuilder toBuilder() =>
      PaymentMethodSplitBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PaymentMethodSplit &&
        count == other.count &&
        method == other.method;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, count.hashCode);
    _$hash = $jc(_$hash, method.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PaymentMethodSplit')
          ..add('count', count)
          ..add('method', method))
        .toString();
  }
}

class PaymentMethodSplitBuilder
    implements Builder<PaymentMethodSplit, PaymentMethodSplitBuilder> {
  _$PaymentMethodSplit? _$v;

  int? _count;
  int? get count => _$this._count;
  set count(int? count) => _$this._count = count;

  String? _method;
  String? get method => _$this._method;
  set method(String? method) => _$this._method = method;

  PaymentMethodSplitBuilder() {
    PaymentMethodSplit._defaults(this);
  }

  PaymentMethodSplitBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _count = $v.count;
      _method = $v.method;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PaymentMethodSplit other) {
    _$v = other as _$PaymentMethodSplit;
  }

  @override
  void update(void Function(PaymentMethodSplitBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PaymentMethodSplit build() => _build();

  _$PaymentMethodSplit _build() {
    final _$result = _$v ??
        _$PaymentMethodSplit._(
          count: BuiltValueNullFieldError.checkNotNull(
              count, r'PaymentMethodSplit', 'count'),
          method: BuiltValueNullFieldError.checkNotNull(
              method, r'PaymentMethodSplit', 'method'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
