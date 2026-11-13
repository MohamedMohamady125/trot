// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rating_bucket.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RatingBucket extends RatingBucket {
  @override
  final int count;
  @override
  final num pct;
  @override
  final int stars;

  factory _$RatingBucket([void Function(RatingBucketBuilder)? updates]) =>
      (RatingBucketBuilder()..update(updates))._build();

  _$RatingBucket._(
      {required this.count, required this.pct, required this.stars})
      : super._();
  @override
  RatingBucket rebuild(void Function(RatingBucketBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RatingBucketBuilder toBuilder() => RatingBucketBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RatingBucket &&
        count == other.count &&
        pct == other.pct &&
        stars == other.stars;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, count.hashCode);
    _$hash = $jc(_$hash, pct.hashCode);
    _$hash = $jc(_$hash, stars.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RatingBucket')
          ..add('count', count)
          ..add('pct', pct)
          ..add('stars', stars))
        .toString();
  }
}

class RatingBucketBuilder
    implements Builder<RatingBucket, RatingBucketBuilder> {
  _$RatingBucket? _$v;

  int? _count;
  int? get count => _$this._count;
  set count(int? count) => _$this._count = count;

  num? _pct;
  num? get pct => _$this._pct;
  set pct(num? pct) => _$this._pct = pct;

  int? _stars;
  int? get stars => _$this._stars;
  set stars(int? stars) => _$this._stars = stars;

  RatingBucketBuilder() {
    RatingBucket._defaults(this);
  }

  RatingBucketBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _count = $v.count;
      _pct = $v.pct;
      _stars = $v.stars;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RatingBucket other) {
    _$v = other as _$RatingBucket;
  }

  @override
  void update(void Function(RatingBucketBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RatingBucket build() => _build();

  _$RatingBucket _build() {
    final _$result = _$v ??
        _$RatingBucket._(
          count: BuiltValueNullFieldError.checkNotNull(
              count, r'RatingBucket', 'count'),
          pct: BuiltValueNullFieldError.checkNotNull(
              pct, r'RatingBucket', 'pct'),
          stars: BuiltValueNullFieldError.checkNotNull(
              stars, r'RatingBucket', 'stars'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
