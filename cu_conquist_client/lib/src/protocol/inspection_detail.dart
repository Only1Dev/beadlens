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
import 'defect_finding.dart' as _ina6hd2e;
import 'inspection.dart' as _iuwlgp2x;

abstract class InspectionDetail
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  InspectionDetail._({
    required this.inspection,
    required this.findings,
    this.signedImageUrl,
    required this.inspectorName,
  });

  factory InspectionDetail({
    required _iuwlgp2x.Inspection inspection,
    required List<_ina6hd2e.DefectFinding> findings,
    String? signedImageUrl,
    required String inspectorName,
  }) = _InspectionDetailImpl;

  factory InspectionDetail.fromJson(Map<String, dynamic> jsonSerialization) {
    return InspectionDetail(
      inspection: _ihtefkgx.Protocol().deserialize<_iuwlgp2x.Inspection>(
        jsonSerialization['inspection'],
      ),
      findings: _ihtefkgx.Protocol().deserialize<List<_ina6hd2e.DefectFinding>>(
        jsonSerialization['findings'],
      ),
      signedImageUrl: jsonSerialization['signedImageUrl'] as String?,
      inspectorName: jsonSerialization['inspectorName'] as String,
    );
  }

  _iuwlgp2x.Inspection inspection;

  List<_ina6hd2e.DefectFinding> findings;

  String? signedImageUrl;

  String inspectorName;

  /// Returns a shallow copy of this [InspectionDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  InspectionDetail copyWith({
    _iuwlgp2x.Inspection? inspection,
    List<_ina6hd2e.DefectFinding>? findings,
    String? signedImageUrl,
    String? inspectorName,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'InspectionDetail',
      'inspection': inspection.toJson(),
      'findings': findings.toJson(valueToJson: (v) => v.toJson()),
      if (signedImageUrl != null) 'signedImageUrl': signedImageUrl,
      'inspectorName': inspectorName,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'InspectionDetail',
      'inspection': inspection.toJsonForProtocol(),
      'findings': findings.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (signedImageUrl != null) 'signedImageUrl': signedImageUrl,
      'inspectorName': inspectorName,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _InspectionDetailImpl extends InspectionDetail {
  _InspectionDetailImpl({
    required _iuwlgp2x.Inspection inspection,
    required List<_ina6hd2e.DefectFinding> findings,
    String? signedImageUrl,
    required String inspectorName,
  }) : super._(
         inspection: inspection,
         findings: findings,
         signedImageUrl: signedImageUrl,
         inspectorName: inspectorName,
       );

  /// Returns a shallow copy of this [InspectionDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  InspectionDetail copyWith({
    _iuwlgp2x.Inspection? inspection,
    List<_ina6hd2e.DefectFinding>? findings,
    Object? signedImageUrl = _Undefined,
    String? inspectorName,
  }) {
    return InspectionDetail(
      inspection: inspection ?? this.inspection.copyWith(),
      findings: findings ?? this.findings.map((e0) => e0.copyWith()).toList(),
      signedImageUrl: signedImageUrl is String?
          ? signedImageUrl
          : this.signedImageUrl,
      inspectorName: inspectorName ?? this.inspectorName,
    );
  }
}
