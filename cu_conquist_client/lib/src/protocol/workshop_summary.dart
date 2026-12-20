/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:cu_conquist_client/src/protocol/protocol.dart' as _ihtefkgx;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'inspection_detail.dart' as _iko96ipm;

abstract class WorkshopSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  WorkshopSummary._({
    required this.totalCount,
    required this.passCount,
    required this.reviewCount,
    required this.failCount,
    required this.categoryCounts,
    required this.recentInspections,
  });

  factory WorkshopSummary({
    required int totalCount,
    required int passCount,
    required int reviewCount,
    required int failCount,
    required Map<String, int> categoryCounts,
    required List<_iko96ipm.InspectionDetail> recentInspections,
  }) = _WorkshopSummaryImpl;

  factory WorkshopSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return WorkshopSummary(
      totalCount: jsonSerialization['totalCount'] as int,
      passCount: jsonSerialization['passCount'] as int,
      reviewCount: jsonSerialization['reviewCount'] as int,
      failCount: jsonSerialization['failCount'] as int,
      categoryCounts: _ihtefkgx.Protocol().deserialize<Map<String, int>>(
        jsonSerialization['categoryCounts'],
      ),
      recentInspections: _ihtefkgx.Protocol()
          .deserialize<List<_iko96ipm.InspectionDetail>>(
            jsonSerialization['recentInspections'],
          ),
    );
  }

  int totalCount;

  int passCount;

  int reviewCount;

  int failCount;

  Map<String, int> categoryCounts;

  List<_iko96ipm.InspectionDetail> recentInspections;

  /// Returns a shallow copy of this [WorkshopSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  WorkshopSummary copyWith({
    int? totalCount,
    int? passCount,
    int? reviewCount,
    int? failCount,
    Map<String, int>? categoryCounts,
    List<_iko96ipm.InspectionDetail>? recentInspections,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WorkshopSummary',
      'totalCount': totalCount,
      'passCount': passCount,
      'reviewCount': reviewCount,
      'failCount': failCount,
      'categoryCounts': categoryCounts.toJson(),
      'recentInspections': recentInspections.toJson(
        valueToJson: (v) => v.toJson(),
      ),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WorkshopSummary',
      'totalCount': totalCount,
      'passCount': passCount,
      'reviewCount': reviewCount,
      'failCount': failCount,
      'categoryCounts': categoryCounts.toJson(),
      'recentInspections': recentInspections.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _WorkshopSummaryImpl extends WorkshopSummary {
  _WorkshopSummaryImpl({
    required int totalCount,
    required int passCount,
    required int reviewCount,
    required int failCount,
    required Map<String, int> categoryCounts,
    required List<_iko96ipm.InspectionDetail> recentInspections,
  }) : super._(
         totalCount: totalCount,
         passCount: passCount,
         reviewCount: reviewCount,
         failCount: failCount,
         categoryCounts: categoryCounts,
         recentInspections: recentInspections,
       );

  /// Returns a shallow copy of this [WorkshopSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  WorkshopSummary copyWith({
    int? totalCount,
    int? passCount,
    int? reviewCount,
    int? failCount,
    Map<String, int>? categoryCounts,
    List<_iko96ipm.InspectionDetail>? recentInspections,
  }) {
    return WorkshopSummary(
      totalCount: totalCount ?? this.totalCount,
      passCount: passCount ?? this.passCount,
      reviewCount: reviewCount ?? this.reviewCount,
      failCount: failCount ?? this.failCount,
      categoryCounts:
          categoryCounts ??
          this.categoryCounts.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
      recentInspections:
          recentInspections ??
          this.recentInspections.map((e0) => e0.copyWith()).toList(),
    );
  }
}
