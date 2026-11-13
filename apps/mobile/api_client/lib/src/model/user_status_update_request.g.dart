// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_status_update_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UserStatusUpdateRequest extends UserStatusUpdateRequest {
  @override
  final String? reason;
  @override
  final UserStatus status;

  factory _$UserStatusUpdateRequest(
          [void Function(UserStatusUpdateRequestBuilder)? updates]) =>
      (UserStatusUpdateRequestBuilder()..update(updates))._build();

  _$UserStatusUpdateRequest._({this.reason, required this.status}) : super._();
  @override
  UserStatusUpdateRequest rebuild(
          void Function(UserStatusUpdateRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UserStatusUpdateRequestBuilder toBuilder() =>
      UserStatusUpdateRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UserStatusUpdateRequest &&
        reason == other.reason &&
        status == other.status;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UserStatusUpdateRequest')
          ..add('reason', reason)
          ..add('status', status))
        .toString();
  }
}

class UserStatusUpdateRequestBuilder
    implements
        Builder<UserStatusUpdateRequest, UserStatusUpdateRequestBuilder> {
  _$UserStatusUpdateRequest? _$v;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  UserStatus? _status;
  UserStatus? get status => _$this._status;
  set status(UserStatus? status) => _$this._status = status;

  UserStatusUpdateRequestBuilder() {
    UserStatusUpdateRequest._defaults(this);
  }

  UserStatusUpdateRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _reason = $v.reason;
      _status = $v.status;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UserStatusUpdateRequest other) {
    _$v = other as _$UserStatusUpdateRequest;
  }

  @override
  void update(void Function(UserStatusUpdateRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UserStatusUpdateRequest build() => _build();

  _$UserStatusUpdateRequest _build() {
    final _$result = _$v ??
        _$UserStatusUpdateRequest._(
          reason: reason,
          status: BuiltValueNullFieldError.checkNotNull(
              status, r'UserStatusUpdateRequest', 'status'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
