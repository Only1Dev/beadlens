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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class ReportPayload
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ReportPayload._({
    required this.inspectionId,
    required this.weldTag,
    required this.plainTextReport,
    required this.generatedAt,
  });

  factory ReportPayload({
    required int inspectionId,
    required String weldTag,
    required String plainTextReport,
    required DateTime generatedAt,
  }) = _ReportPayloadImpl;

  factory ReportPayload.fromJson(Map<String, dynamic> jsonSerialization) {
    return ReportPayload(
      inspectionId: jsonSerialization['inspectionId'] as int,
      weldTag: jsonSerialization['weldTag'] as String,
      plainTextReport: jsonSerialization['plainTextReport'] as String,
      generatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['generatedAt'],
      ),
    );
  }

  int inspectionId;

  String weldTag;

  String plainTextReport;

  DateTime generatedAt;

  /// Returns a shallow copy of this [ReportPayload]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ReportPayload copyWith({
    int? inspectionId,
    String? weldTag,
    String? plainTextReport,
    DateTime? generatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReportPayload',
      'inspectionId': inspectionId,
      'weldTag': weldTag,
      'plainTextReport': plainTextReport,
      'generatedAt': generatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ReportPayload',
      'inspectionId': inspectionId,
      'weldTag': weldTag,
      'plainTextReport': plainTextReport,
      'generatedAt': generatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ReportPayloadImpl extends ReportPayload {
  _ReportPayloadImpl({
    required int inspectionId,
    required String weldTag,
    required String plainTextReport,
    required DateTime generatedAt,
  }) : super._(
         inspectionId: inspectionId,
         weldTag: weldTag,
         plainTextReport: plainTextReport,
         generatedAt: generatedAt,
       );

  /// Returns a shallow copy of this [ReportPayload]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ReportPayload copyWith({
    int? inspectionId,
    String? weldTag,
    String? plainTextReport,
    DateTime? generatedAt,
  }) {
    return ReportPayload(
      inspectionId: inspectionId ?? this.inspectionId,
      weldTag: weldTag ?? this.weldTag,
      plainTextReport: plainTextReport ?? this.plainTextReport,
      generatedAt: generatedAt ?? this.generatedAt,
    );
  }
}
