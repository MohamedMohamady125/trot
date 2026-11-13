// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'email_stats.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$EmailStats extends EmailStats {
  @override
  final BuiltList<BuiltMap<String, ByKindInnerValue>> byKind;
  @override
  final int sent7d;

  factory _$EmailStats([void Function(EmailStatsBuilder)? updates]) =>
      (EmailStatsBuilder()..update(updates))._build();

  _$EmailStats._({required this.byKind, required this.sent7d}) : super._();
  @override
  EmailStats rebuild(void Function(EmailStatsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  EmailStatsBuilder toBuilder() => EmailStatsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is EmailStats &&
        byKind == other.byKind &&
        sent7d == other.sent7d;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, byKind.hashCode);
    _$hash = $jc(_$hash, sent7d.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'EmailStats')
          ..add('byKind', byKind)
          ..add('sent7d', sent7d))
        .toString();
  }
}

class EmailStatsBuilder implements Builder<EmailStats, EmailStatsBuilder> {
  _$EmailStats? _$v;

  ListBuilder<BuiltMap<String, ByKindInnerValue>>? _byKind;
  ListBuilder<BuiltMap<String, ByKindInnerValue>> get byKind =>
      _$this._byKind ??= ListBuilder<BuiltMap<String, ByKindInnerValue>>();
  set byKind(ListBuilder<BuiltMap<String, ByKindInnerValue>>? byKind) =>
      _$this._byKind = byKind;

  int? _sent7d;
  int? get sent7d => _$this._sent7d;
  set sent7d(int? sent7d) => _$this._sent7d = sent7d;

  EmailStatsBuilder() {
    EmailStats._defaults(this);
  }

  EmailStatsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _byKind = $v.byKind.toBuilder();
      _sent7d = $v.sent7d;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(EmailStats other) {
    _$v = other as _$EmailStats;
  }

  @override
  void update(void Function(EmailStatsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  EmailStats build() => _build();

  _$EmailStats _build() {
    _$EmailStats _$result;
    try {
      _$result = _$v ??
          _$EmailStats._(
            byKind: byKind.build(),
            sent7d: BuiltValueNullFieldError.checkNotNull(
                sent7d, r'EmailStats', 'sent7d'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'byKind';
        byKind.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'EmailStats', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
