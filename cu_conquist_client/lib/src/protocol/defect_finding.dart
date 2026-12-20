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
import 'defect_category.dart' as _ipbnnhsr;
import 'inspection.dart' as _iuwlgp2x;
import 'severity_level.dart' as _ifqynyy2;

abstract class DefectFinding
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DefectFinding._({
    this.id,
    required this.inspectionId,
    this.inspection,
    required this.category,
    required this.severity,
    this.confidence,
    required this.boxX,
    required this.boxY,
    required this.boxWidth,
    required this.boxHeight,
    String? source,
    bool? confirmed,
    this.note,
    DateTime? createdAt,
  }) : source = source ?? 'inspector',
       confirmed = confirmed ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory DefectFinding({
    int? id,
    required int inspectionId,
    _iuwlgp2x.Inspection? inspection,
    required _ipbnnhsr.DefectCategory category,
    required _ifqynyy2.SeverityLevel severity,
    double? confidence,
    required double boxX,
    required double boxY,
    required double boxWidth,
    required double boxHeight,
    String? source,
    bool? confirmed,
    String? note,
    DateTime? createdAt,
  }) = _DefectFindingImpl;

  factory DefectFinding.fromJson(Map<String, dynamic> jsonSerialization) {
    return DefectFinding(
      id: jsonSerialization['id'] as int?,
      inspectionId: jsonSerialization['inspectionId'] as int,
      inspection: jsonSerialization['inspection'] == null
          ? null
          : _ihtefkgx.Protocol().deserialize<_iuwlgp2x.Inspection>(
              jsonSerialization['inspection'],
            ),
      category: _ipbnnhsr.DefectCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      severity: _ifqynyy2.SeverityLevel.fromJson(
        (jsonSerialization['severity'] as String),
      ),
      confidence: (jsonSerialization['confidence'] as num?)?.toDouble(),
      boxX: (jsonSerialization['boxX'] as num).toDouble(),
      boxY: (jsonSerialization['boxY'] as num).toDouble(),
      boxWidth: (jsonSerialization['boxWidth'] as num).toDouble(),
      boxHeight: (jsonSerialization['boxHeight'] as num).toDouble(),
      source: jsonSerialization['source'] as String?,
      confirmed: jsonSerialization['confirmed'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['confirmed']),
      note: jsonSerialization['note'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int inspectionId;

  _iuwlgp2x.Inspection? inspection;

  _ipbnnhsr.DefectCategory category;

  _ifqynyy2.SeverityLevel severity;

  double? confidence;

  double boxX;

  double boxY;

  double boxWidth;

  double boxHeight;

  String source;

  bool confirmed;

  String? note;

  DateTime createdAt;

  /// Returns a shallow copy of this [DefectFinding]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DefectFinding copyWith({
    int? id,
    int? inspectionId,
    _iuwlgp2x.Inspection? inspection =
        const _UndefinedDefectFinding$inspection(),
    _ipbnnhsr.DefectCategory? category,
    _ifqynyy2.SeverityLevel? severity,
    double? confidence,
    double? boxX,
    double? boxY,
    double? boxWidth,
    double? boxHeight,
    String? source,
    bool? confirmed,
    String? note,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DefectFinding',
      if (id != null) 'id': id,
      'inspectionId': inspectionId,
      if (inspection != null) 'inspection': inspection?.toJson(),
      'category': category.toJson(),
      'severity': severity.toJson(),
      if (confidence != null) 'confidence': confidence,
      'boxX': boxX,
      'boxY': boxY,
      'boxWidth': boxWidth,
      'boxHeight': boxHeight,
      'source': source,
      'confirmed': confirmed,
      if (note != null) 'note': note,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DefectFinding',
      if (id != null) 'id': id,
      'inspectionId': inspectionId,
      if (inspection != null) 'inspection': inspection?.toJsonForProtocol(),
      'category': category.toJson(),
      'severity': severity.toJson(),
      if (confidence != null) 'confidence': confidence,
      'boxX': boxX,
      'boxY': boxY,
      'boxWidth': boxWidth,
      'boxHeight': boxHeight,
      'source': source,
      'confirmed': confirmed,
      if (note != null) 'note': note,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedDefectFinding$inspection extends _isc.UndefinedSentinel
    implements _iuwlgp2x.Inspection {
  const _UndefinedDefectFinding$inspection();
}

class _DefectFindingImpl extends DefectFinding {
  _DefectFindingImpl({
    int? id,
    required int inspectionId,
    _iuwlgp2x.Inspection? inspection,
    required _ipbnnhsr.DefectCategory category,
    required _ifqynyy2.SeverityLevel severity,
    double? confidence,
    required double boxX,
    required double boxY,
    required double boxWidth,
    required double boxHeight,
    String? source,
    bool? confirmed,
    String? note,
    DateTime? createdAt,
  }) : super._(
         id: id,
         inspectionId: inspectionId,
         inspection: inspection,
         category: category,
         severity: severity,
         confidence: confidence,
         boxX: boxX,
         boxY: boxY,
         boxWidth: boxWidth,
         boxHeight: boxHeight,
         source: source,
         confirmed: confirmed,
         note: note,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [DefectFinding]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DefectFinding copyWith({
    Object? id = _Undefined,
    int? inspectionId,
    _iuwlgp2x.Inspection? inspection =
        const _UndefinedDefectFinding$inspection(),
    _ipbnnhsr.DefectCategory? category,
    _ifqynyy2.SeverityLevel? severity,
    Object? confidence = _Undefined,
    double? boxX,
    double? boxY,
    double? boxWidth,
    double? boxHeight,
    String? source,
    bool? confirmed,
    Object? note = _Undefined,
    DateTime? createdAt,
  }) {
    return DefectFinding(
      id: id is int? ? id : this.id,
      inspectionId: inspectionId ?? this.inspectionId,
      inspection: inspection is _isc.UndefinedSentinel
          ? this.inspection?.copyWith()
          : inspection,
      category: category ?? this.category,
      severity: severity ?? this.severity,
      confidence: confidence is double? ? confidence : this.confidence,
      boxX: boxX ?? this.boxX,
      boxY: boxY ?? this.boxY,
      boxWidth: boxWidth ?? this.boxWidth,
      boxHeight: boxHeight ?? this.boxHeight,
      source: source ?? this.source,
      confirmed: confirmed ?? this.confirmed,
      note: note is String? ? note : this.note,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
