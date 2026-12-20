import 'dart:typed_data';

import 'package:cu_conquist_client/cu_conquist_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../client.dart';

/// Selected status filter for the workshop ledger.
class StatusFilterNotifier extends Notifier<InspectionStatus?> {
  @override
  InspectionStatus? build() => null;

  void setFilter(InspectionStatus? status) {
    state = status;
  }
}

final statusFilterProvider =
    NotifierProvider<StatusFilterNotifier, InspectionStatus?>(
      StatusFilterNotifier.new,
    );

/// Workshop-scoped list of [InspectionDetail] records.
final inspectionsProvider =
    AsyncNotifierProvider<InspectionsNotifier, List<InspectionDetail>>(
      InspectionsNotifier.new,
    );

class InspectionsNotifier extends AsyncNotifier<List<InspectionDetail>> {
  @override
  Future<List<InspectionDetail>> build() async {
    final filter = ref.watch(statusFilterProvider);
    return client.inspection.listInspections(
      statusFilter: filter,
      limit: 30,
      offset: 0,
    );
  }

  Future<void> refresh() async {
    final filter = ref.read(statusFilterProvider);
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => client.inspection.listInspections(
        statusFilter: filter,
        limit: 30,
        offset: 0,
      ),
    );
  }

  /// Performs the 3-step Serverpod private upload + DefectAnalyzer screening.
  Future<InspectionDetail> submitCapturedImage({
    required Uint8List jpegBytes,
    required int imageWidth,
    required int imageHeight,
    required String weldTag,
    String? material,
    double? tiltDegrees,
    double? stabilityScore,
    double? lightingScore,
  }) async {
    final session = await client.inspection.createUploadSession(
      weldTag,
      material: material,
      tiltDegrees: tiltDegrees,
      stabilityScore: stabilityScore,
      lightingScore: lightingScore,
    );

    final uploader = FileUploader(session.uploadDescription);
    final uploaded = await uploader.uploadByteData(
      ByteData.sublistView(jpegBytes),
    );
    if (!uploaded) {
      throw InspectionException(
        message: 'Image upload to Serverpod storage failed.',
        code: 'upload_failed',
      );
    }

    final detail = await client.inspection.completeUploadAndAnalyze(
      session.inspectionId,
      imageWidth,
      imageHeight,
    );

    ref.invalidateSelf();
    ref.invalidate(workshopSummaryProvider);
    return detail;
  }

  Future<void> deleteInspection(int inspectionId) async {
    await client.inspection.deleteInspection(inspectionId);
    ref.invalidateSelf();
    ref.invalidate(workshopSummaryProvider);
  }
}

/// Workshop-wide KPI summary and defect breakdown.
final workshopSummaryProvider = FutureProvider<WorkshopSummary>((ref) async {
  return client.report.getWorkshopSummary();
});

/// Single inspection detail provider keyed by [inspectionId].
final inspectionDetailProvider = FutureProvider.family<InspectionDetail, int>((
  ref,
  inspectionId,
) async {
  return client.inspection.getInspectionDetail(inspectionId);
});
