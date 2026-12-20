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
import 'inspection_modality.dart' as _id93o84h;
import 'inspection_status.dart' as _io7c4zwf;
import 'inspector_profile.dart' as _ihuy7w29;
import 'severity_level.dart' as _ifqynyy2;
import 'workshop.dart' as _if1e96m2;

abstract class Inspection
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Inspection._({
    this.id,
    required this.workshopId,
    this.workshop,
    required this.inspectorId,
    this.inspector,
    required this.weldTag,
    this.material,
    _id93o84h.InspectionModality? modality,
    required this.imagePath,
    this.imageWidth,
    this.imageHeight,
    this.tiltDegrees,
    this.stabilityScore,
    this.lightingScore,
    _ifqynyy2.SeverityLevel? overallSeverity,
    _io7c4zwf.InspectionStatus? status,
    String? analysisSource,
    this.modelVersion,
    this.notes,
    DateTime? createdAt,
    this.reviewedAt,
  }) : modality = modality ?? _id93o84h.InspectionModality.visualRgb,
       overallSeverity = overallSeverity ?? _ifqynyy2.SeverityLevel.none,
       status = status ?? _io7c4zwf.InspectionStatus.uploading,
       analysisSource = analysisSource ?? 'manual_review_fallback',
       createdAt = createdAt ?? DateTime.now();

  factory Inspection({
    int? id,
    required int workshopId,
    _if1e96m2.Workshop? workshop,
    required int inspectorId,
    _ihuy7w29.InspectorProfile? inspector,
    required String weldTag,
    String? material,
    _id93o84h.InspectionModality? modality,
    required String imagePath,
    int? imageWidth,
    int? imageHeight,
    double? tiltDegrees,
    double? stabilityScore,
    double? lightingScore,
    _ifqynyy2.SeverityLevel? overallSeverity,
    _io7c4zwf.InspectionStatus? status,
    String? analysisSource,
    String? modelVersion,
    String? notes,
    DateTime? createdAt,
    DateTime? reviewedAt,
  }) = _InspectionImpl;

  factory Inspection.fromJson(Map<String, dynamic> jsonSerialization) {
    return Inspection(
      id: jsonSerialization['id'] as int?,
      workshopId: jsonSerialization['workshopId'] as int,
      workshop: jsonSerialization['workshop'] == null
          ? null
          : _ihtefkgx.Protocol().deserialize<_if1e96m2.Workshop>(
              jsonSerialization['workshop'],
            ),
      inspectorId: jsonSerialization['inspectorId'] as int,
      inspector: jsonSerialization['inspector'] == null
          ? null
          : _ihtefkgx.Protocol().deserialize<_ihuy7w29.InspectorProfile>(
              jsonSerialization['inspector'],
            ),
      weldTag: jsonSerialization['weldTag'] as String,
      material: jsonSerialization['material'] as String?,
      modality: jsonSerialization['modality'] == null
          ? null
          : _id93o84h.InspectionModality.fromJson(
              (jsonSerialization['modality'] as String),
            ),
      imagePath: jsonSerialization['imagePath'] as String,
      imageWidth: jsonSerialization['imageWidth'] as int?,
      imageHeight: jsonSerialization['imageHeight'] as int?,
      tiltDegrees: (jsonSerialization['tiltDegrees'] as num?)?.toDouble(),
      stabilityScore: (jsonSerialization['stabilityScore'] as num?)?.toDouble(),
      lightingScore: (jsonSerialization['lightingScore'] as num?)?.toDouble(),
      overallSeverity: jsonSerialization['overallSeverity'] == null
          ? null
          : _ifqynyy2.SeverityLevel.fromJson(
              (jsonSerialization['overallSeverity'] as String),
            ),
      status: jsonSerialization['status'] == null
          ? null
          : _io7c4zwf.InspectionStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      analysisSource: jsonSerialization['analysisSource'] as String?,
      modelVersion: jsonSerialization['modelVersion'] as String?,
      notes: jsonSerialization['notes'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      reviewedAt: jsonSerialization['reviewedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['reviewedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int workshopId;

  _if1e96m2.Workshop? workshop;

  int inspectorId;

  _ihuy7w29.InspectorProfile? inspector;

  String weldTag;

  String? material;

  _id93o84h.InspectionModality modality;

  String imagePath;

  int? imageWidth;

  int? imageHeight;

  double? tiltDegrees;

  double? stabilityScore;

  double? lightingScore;

  _ifqynyy2.SeverityLevel overallSeverity;

  _io7c4zwf.InspectionStatus status;

  String analysisSource;

  String? modelVersion;

  String? notes;

  DateTime createdAt;

  DateTime? reviewedAt;

  /// Returns a shallow copy of this [Inspection]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Inspection copyWith({
    int? id,
    int? workshopId,
    _if1e96m2.Workshop? workshop = const _UndefinedInspection$workshop(),
    int? inspectorId,
    _ihuy7w29.InspectorProfile? inspector =
        const _UndefinedInspection$inspector(),
    String? weldTag,
    String? material,
    _id93o84h.InspectionModality? modality,
    String? imagePath,
    int? imageWidth,
    int? imageHeight,
    double? tiltDegrees,
    double? stabilityScore,
    double? lightingScore,
    _ifqynyy2.SeverityLevel? overallSeverity,
    _io7c4zwf.InspectionStatus? status,
    String? analysisSource,
    String? modelVersion,
    String? notes,
    DateTime? createdAt,
    DateTime? reviewedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Inspection',
      if (id != null) 'id': id,
      'workshopId': workshopId,
      if (workshop != null) 'workshop': workshop?.toJson(),
      'inspectorId': inspectorId,
      if (inspector != null) 'inspector': inspector?.toJson(),
      'weldTag': weldTag,
      if (material != null) 'material': material,
      'modality': modality.toJson(),
      'imagePath': imagePath,
      if (imageWidth != null) 'imageWidth': imageWidth,
      if (imageHeight != null) 'imageHeight': imageHeight,
      if (tiltDegrees != null) 'tiltDegrees': tiltDegrees,
      if (stabilityScore != null) 'stabilityScore': stabilityScore,
      if (lightingScore != null) 'lightingScore': lightingScore,
      'overallSeverity': overallSeverity.toJson(),
      'status': status.toJson(),
      'analysisSource': analysisSource,
      if (modelVersion != null) 'modelVersion': modelVersion,
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
      if (reviewedAt != null) 'reviewedAt': reviewedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Inspection',
      if (id != null) 'id': id,
      'workshopId': workshopId,
      if (workshop != null) 'workshop': workshop?.toJsonForProtocol(),
      'inspectorId': inspectorId,
      if (inspector != null) 'inspector': inspector?.toJsonForProtocol(),
      'weldTag': weldTag,
      if (material != null) 'material': material,
      'modality': modality.toJson(),
      'imagePath': imagePath,
      if (imageWidth != null) 'imageWidth': imageWidth,
      if (imageHeight != null) 'imageHeight': imageHeight,
      if (tiltDegrees != null) 'tiltDegrees': tiltDegrees,
      if (stabilityScore != null) 'stabilityScore': stabilityScore,
      if (lightingScore != null) 'lightingScore': lightingScore,
      'overallSeverity': overallSeverity.toJson(),
      'status': status.toJson(),
      'analysisSource': analysisSource,
      if (modelVersion != null) 'modelVersion': modelVersion,
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
      if (reviewedAt != null) 'reviewedAt': reviewedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedInspection$workshop extends _isc.UndefinedSentinel
    implements _if1e96m2.Workshop {
  const _UndefinedInspection$workshop();
}

class _UndefinedInspection$inspector extends _isc.UndefinedSentinel
    implements _ihuy7w29.InspectorProfile {
  const _UndefinedInspection$inspector();
}

class _InspectionImpl extends Inspection {
  _InspectionImpl({
    int? id,
    required int workshopId,
    _if1e96m2.Workshop? workshop,
    required int inspectorId,
    _ihuy7w29.InspectorProfile? inspector,
    required String weldTag,
    String? material,
    _id93o84h.InspectionModality? modality,
    required String imagePath,
    int? imageWidth,
    int? imageHeight,
    double? tiltDegrees,
    double? stabilityScore,
    double? lightingScore,
    _ifqynyy2.SeverityLevel? overallSeverity,
    _io7c4zwf.InspectionStatus? status,
    String? analysisSource,
    String? modelVersion,
    String? notes,
    DateTime? createdAt,
    DateTime? reviewedAt,
  }) : super._(
         id: id,
         workshopId: workshopId,
         workshop: workshop,
         inspectorId: inspectorId,
         inspector: inspector,
         weldTag: weldTag,
         material: material,
         modality: modality,
         imagePath: imagePath,
         imageWidth: imageWidth,
         imageHeight: imageHeight,
         tiltDegrees: tiltDegrees,
         stabilityScore: stabilityScore,
         lightingScore: lightingScore,
         overallSeverity: overallSeverity,
         status: status,
         analysisSource: analysisSource,
         modelVersion: modelVersion,
         notes: notes,
         createdAt: createdAt,
         reviewedAt: reviewedAt,
       );

  /// Returns a shallow copy of this [Inspection]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Inspection copyWith({
    Object? id = _Undefined,
    int? workshopId,
    _if1e96m2.Workshop? workshop = const _UndefinedInspection$workshop(),
    int? inspectorId,
    _ihuy7w29.InspectorProfile? inspector =
        const _UndefinedInspection$inspector(),
    String? weldTag,
    Object? material = _Undefined,
    _id93o84h.InspectionModality? modality,
    String? imagePath,
    Object? imageWidth = _Undefined,
    Object? imageHeight = _Undefined,
    Object? tiltDegrees = _Undefined,
    Object? stabilityScore = _Undefined,
    Object? lightingScore = _Undefined,
    _ifqynyy2.SeverityLevel? overallSeverity,
    _io7c4zwf.InspectionStatus? status,
    String? analysisSource,
    Object? modelVersion = _Undefined,
    Object? notes = _Undefined,
    DateTime? createdAt,
    DateTime? reviewedAt = const _isc.$UndefinedDateTime(),
  }) {
    return Inspection(
      id: id is int? ? id : this.id,
      workshopId: workshopId ?? this.workshopId,
      workshop: workshop is _isc.UndefinedSentinel
          ? this.workshop?.copyWith()
          : workshop,
      inspectorId: inspectorId ?? this.inspectorId,
      inspector: inspector is _isc.UndefinedSentinel
          ? this.inspector?.copyWith()
          : inspector,
      weldTag: weldTag ?? this.weldTag,
      material: material is String? ? material : this.material,
      modality: modality ?? this.modality,
      imagePath: imagePath ?? this.imagePath,
      imageWidth: imageWidth is int? ? imageWidth : this.imageWidth,
      imageHeight: imageHeight is int? ? imageHeight : this.imageHeight,
      tiltDegrees: tiltDegrees is double? ? tiltDegrees : this.tiltDegrees,
      stabilityScore: stabilityScore is double?
          ? stabilityScore
          : this.stabilityScore,
      lightingScore: lightingScore is double?
          ? lightingScore
          : this.lightingScore,
      overallSeverity: overallSeverity ?? this.overallSeverity,
      status: status ?? this.status,
      analysisSource: analysisSource ?? this.analysisSource,
      modelVersion: modelVersion is String? ? modelVersion : this.modelVersion,
      notes: notes is String? ? notes : this.notes,
      createdAt: createdAt ?? this.createdAt,
      reviewedAt: reviewedAt is _isc.UndefinedSentinel
          ? this.reviewedAt
          : reviewedAt,
    );
  }
}
