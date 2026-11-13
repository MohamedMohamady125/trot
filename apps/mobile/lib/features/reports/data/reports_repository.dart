import 'package:campus_api/campus_api.dart';
import 'package:campusconnect/core/network/api_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Wires the report sheet to POST /reports (QA #1: the sheet used to confirm
/// "a moderator will review this" and silently discard the report).
class ReportsRepository {
  ReportsRepository(this._api);

  final CampusApi _api;

  /// [detail] and [context] are folded into the reason line — the API takes
  /// one free-text reason and a typed target.
  Future<void> submit({
    required ReportTargetType targetType,
    required String targetId,
    required String reason,
    String detail = '',
    String? context,
  }) async {
    final parts = [
      reason,
      if (detail.isNotEmpty) detail,
      if (context != null) '($context)',
    ];
    await _api.getReportsApi().createReportApiV1ReportsPost(
      reportCreateRequest: ReportCreateRequest(
        (b) => b
          ..targetType = targetType
          ..targetId = targetId
          ..reason = parts.join(' — '),
      ),
    );
  }
}

final reportsRepositoryProvider = Provider<ReportsRepository>(
  (ref) => ReportsRepository(ref.watch(campusApiProvider)),
);
