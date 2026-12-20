/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_null_comparison

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:cu_conquist_server/src/generated/protocol.dart' as _i09i8d24;
import 'package:serverpod/serverpod.dart' as _is;
import 'inspection_modality.dart' as _id93o84h;
import 'inspection_status.dart' as _io7c4zwf;
import 'inspector_profile.dart' as _ihuy7w29;
import 'severity_level.dart' as _ifqynyy2;
import 'workshop.dart' as _if1e96m2;

abstract class Inspection
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _i09i8d24.Protocol().deserialize<_if1e96m2.Workshop>(
              jsonSerialization['workshop'],
            ),
      inspectorId: jsonSerialization['inspectorId'] as int,
      inspector: jsonSerialization['inspector'] == null
          ? null
          : _i09i8d24.Protocol().deserialize<_ihuy7w29.InspectorProfile>(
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
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      reviewedAt: jsonSerialization['reviewedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['reviewedAt']),
    );
  }

  static final t = InspectionTable();

  static const db = InspectionRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Inspection]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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
    DateTime? reviewedAt = const _is.$UndefinedDateTime(),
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

  static InspectionInclude include({
    _if1e96m2.WorkshopInclude? workshop,
    _ihuy7w29.InspectorProfileInclude? inspector,
  }) {
    return InspectionInclude._(
      workshop: workshop,
      inspector: inspector,
    );
  }

  static InspectionIncludeList includeList({
    _is.WhereExpressionBuilder<InspectionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InspectionTable>? orderBy,
    _is.OrderByListBuilder<InspectionTable>? orderByList,
    InspectionInclude? include,
  }) {
    return InspectionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Inspection.t),
      orderByList: orderByList?.call(Inspection.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedInspection$workshop extends _is.UndefinedSentinel
    implements _if1e96m2.Workshop {
  const _UndefinedInspection$workshop();
}

class _UndefinedInspection$inspector extends _is.UndefinedSentinel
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
  @_is.useResult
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
    DateTime? reviewedAt = const _is.$UndefinedDateTime(),
  }) {
    return Inspection(
      id: id is int? ? id : this.id,
      workshopId: workshopId ?? this.workshopId,
      workshop: workshop is _is.UndefinedSentinel
          ? this.workshop?.copyWith()
          : workshop,
      inspectorId: inspectorId ?? this.inspectorId,
      inspector: inspector is _is.UndefinedSentinel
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
      reviewedAt: reviewedAt is _is.UndefinedSentinel
          ? this.reviewedAt
          : reviewedAt,
    );
  }
}

class InspectionUpdateTable extends _is.UpdateTable<InspectionTable> {
  InspectionUpdateTable(super.table);

  _is.ColumnValue<int, int> workshopId(int value) => _is.ColumnValue(
    table.workshopId,
    value,
  );

  _is.ColumnValue<int, int> inspectorId(int value) => _is.ColumnValue(
    table.inspectorId,
    value,
  );

  _is.ColumnValue<String, String> weldTag(String value) => _is.ColumnValue(
    table.weldTag,
    value,
  );

  _is.ColumnValue<String, String> material(String? value) => _is.ColumnValue(
    table.material,
    value,
  );

  _is.ColumnValue<_id93o84h.InspectionModality, _id93o84h.InspectionModality>
  modality(_id93o84h.InspectionModality value) => _is.ColumnValue(
    table.modality,
    value,
  );

  _is.ColumnValue<String, String> imagePath(String value) => _is.ColumnValue(
    table.imagePath,
    value,
  );

  _is.ColumnValue<int, int> imageWidth(int? value) => _is.ColumnValue(
    table.imageWidth,
    value,
  );

  _is.ColumnValue<int, int> imageHeight(int? value) => _is.ColumnValue(
    table.imageHeight,
    value,
  );

  _is.ColumnValue<double, double> tiltDegrees(double? value) => _is.ColumnValue(
    table.tiltDegrees,
    value,
  );

  _is.ColumnValue<double, double> stabilityScore(double? value) =>
      _is.ColumnValue(
        table.stabilityScore,
        value,
      );

  _is.ColumnValue<double, double> lightingScore(double? value) =>
      _is.ColumnValue(
        table.lightingScore,
        value,
      );

  _is.ColumnValue<_ifqynyy2.SeverityLevel, _ifqynyy2.SeverityLevel>
  overallSeverity(_ifqynyy2.SeverityLevel value) => _is.ColumnValue(
    table.overallSeverity,
    value,
  );

  _is.ColumnValue<_io7c4zwf.InspectionStatus, _io7c4zwf.InspectionStatus>
  status(_io7c4zwf.InspectionStatus value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> analysisSource(String value) =>
      _is.ColumnValue(
        table.analysisSource,
        value,
      );

  _is.ColumnValue<String, String> modelVersion(String? value) =>
      _is.ColumnValue(
        table.modelVersion,
        value,
      );

  _is.ColumnValue<String, String> notes(String? value) => _is.ColumnValue(
    table.notes,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> reviewedAt(DateTime? value) =>
      _is.ColumnValue(
        table.reviewedAt,
        value,
      );
}

class InspectionTable extends _is.Table<int?> {
  InspectionTable({super.tableRelation}) : super(tableName: 'inspection') {
    updateTable = InspectionUpdateTable(this);
    workshopId = _is.ColumnInt(
      'workshopId',
      this,
    );
    inspectorId = _is.ColumnInt(
      'inspectorId',
      this,
    );
    weldTag = _is.ColumnString(
      'weldTag',
      this,
    );
    material = _is.ColumnString(
      'material',
      this,
    );
    modality = _is.ColumnEnum(
      'modality',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    imagePath = _is.ColumnString(
      'imagePath',
      this,
    );
    imageWidth = _is.ColumnInt(
      'imageWidth',
      this,
    );
    imageHeight = _is.ColumnInt(
      'imageHeight',
      this,
    );
    tiltDegrees = _is.ColumnDouble(
      'tiltDegrees',
      this,
    );
    stabilityScore = _is.ColumnDouble(
      'stabilityScore',
      this,
    );
    lightingScore = _is.ColumnDouble(
      'lightingScore',
      this,
    );
    overallSeverity = _is.ColumnEnum(
      'overallSeverity',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    analysisSource = _is.ColumnString(
      'analysisSource',
      this,
      hasDefault: true,
    );
    modelVersion = _is.ColumnString(
      'modelVersion',
      this,
    );
    notes = _is.ColumnString(
      'notes',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    reviewedAt = _is.ColumnDateTime(
      'reviewedAt',
      this,
    );
  }

  late final InspectionUpdateTable updateTable;

  late final _is.ColumnInt workshopId;

  _if1e96m2.WorkshopTable? _workshop;

  late final _is.ColumnInt inspectorId;

  _ihuy7w29.InspectorProfileTable? _inspector;

  late final _is.ColumnString weldTag;

  late final _is.ColumnString material;

  late final _is.ColumnEnum<_id93o84h.InspectionModality> modality;

  late final _is.ColumnString imagePath;

  late final _is.ColumnInt imageWidth;

  late final _is.ColumnInt imageHeight;

  late final _is.ColumnDouble tiltDegrees;

  late final _is.ColumnDouble stabilityScore;

  late final _is.ColumnDouble lightingScore;

  late final _is.ColumnEnum<_ifqynyy2.SeverityLevel> overallSeverity;

  late final _is.ColumnEnum<_io7c4zwf.InspectionStatus> status;

  late final _is.ColumnString analysisSource;

  late final _is.ColumnString modelVersion;

  late final _is.ColumnString notes;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime reviewedAt;

  _if1e96m2.WorkshopTable get workshop {
    if (_workshop != null) return _workshop!;
    _workshop = _is.createRelationTable(
      relationFieldName: 'workshop',
      field: Inspection.t.workshopId,
      foreignField: _if1e96m2.Workshop.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _if1e96m2.WorkshopTable(tableRelation: foreignTableRelation),
    );
    return _workshop!;
  }

  _ihuy7w29.InspectorProfileTable get inspector {
    if (_inspector != null) return _inspector!;
    _inspector = _is.createRelationTable(
      relationFieldName: 'inspector',
      field: Inspection.t.inspectorId,
      foreignField: _ihuy7w29.InspectorProfile.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ihuy7w29.InspectorProfileTable(tableRelation: foreignTableRelation),
    );
    return _inspector!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    workshopId,
    inspectorId,
    weldTag,
    material,
    modality,
    imagePath,
    imageWidth,
    imageHeight,
    tiltDegrees,
    stabilityScore,
    lightingScore,
    overallSeverity,
    status,
    analysisSource,
    modelVersion,
    notes,
    createdAt,
    reviewedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'workshop') {
      return workshop;
    }
    if (relationField == 'inspector') {
      return inspector;
    }
    return null;
  }
}

class InspectionInclude extends _is.IncludeObject {
  InspectionInclude._({
    _if1e96m2.WorkshopInclude? workshop,
    _ihuy7w29.InspectorProfileInclude? inspector,
  }) {
    _workshop = workshop;
    _inspector = inspector;
  }

  _if1e96m2.WorkshopInclude? _workshop;

  _ihuy7w29.InspectorProfileInclude? _inspector;

  @override
  Map<String, _is.Include?> get includes => {
    'workshop': _workshop,
    'inspector': _inspector,
  };

  @override
  _is.Table<int?> get table => Inspection.t;
}

class InspectionIncludeList extends _is.IncludeList {
  InspectionIncludeList._({
    _is.WhereExpressionBuilder<InspectionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Inspection.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Inspection.t;
}

class InspectionRepository {
  const InspectionRepository._();

  final attachRow = const InspectionAttachRowRepository._();

  /// Returns a list of [Inspection]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<Inspection>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InspectionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InspectionTable>? orderBy,
    _is.OrderByListBuilder<InspectionTable>? orderByList,
    _is.Transaction? transaction,
    InspectionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Inspection>(
      where: where?.call(Inspection.t),
      orderBy: orderBy?.call(Inspection.t),
      orderByList: orderByList?.call(Inspection.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Inspection]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `Inspection.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<Inspection>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InspectionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InspectionTable>? orderBy,
    _is.OrderByListBuilder<InspectionTable>? orderByList,
    InspectionInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Inspection>(
      where: where?.call(Inspection.t),
      orderBy: orderBy?.call(Inspection.t),
      orderByList: orderByList?.call(Inspection.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Inspection] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<Inspection?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InspectionTable>? where,
    int? offset,
    _is.OrderByBuilder<InspectionTable>? orderBy,
    _is.OrderByListBuilder<InspectionTable>? orderByList,
    _is.Transaction? transaction,
    InspectionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Inspection>(
      where: where?.call(Inspection.t),
      orderBy: orderBy?.call(Inspection.t),
      orderByList: orderByList?.call(Inspection.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Inspection] by its [id] or null if no such row exists.
  Future<Inspection?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    InspectionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Inspection>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Inspection]s in the list and returns the inserted rows.
  ///
  /// The returned [Inspection]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Inspection>> insert(
    _is.DatabaseSession session,
    List<Inspection> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Inspection>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Inspection] and returns the inserted row.
  ///
  /// The returned [Inspection] will have its `id` field set.
  Future<Inspection> insertRow(
    _is.DatabaseSession session,
    Inspection row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Inspection>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Inspection]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [Inspection]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Inspection>> upsert(
    _is.DatabaseSession session,
    List<Inspection> rows, {
    required _is.ColumnSelections<InspectionTable> conflictColumns,
    _is.ColumnSelections<InspectionTable>? updateColumns,
    _is.WhereExpressionBuilder<InspectionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Inspection>(
      rows,
      conflictColumns: conflictColumns(Inspection.t),
      updateColumns: updateColumns?.call(Inspection.t),
      updateWhere: updateWhere?.call(Inspection.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Inspection] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [Inspection] will have its `id` field set.
  Future<Inspection?> upsertRow(
    _is.DatabaseSession session,
    Inspection row, {
    required _is.ColumnSelections<InspectionTable> conflictColumns,
    _is.ColumnSelections<InspectionTable>? updateColumns,
    _is.WhereExpressionBuilder<InspectionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Inspection>(
      row,
      conflictColumns: conflictColumns(Inspection.t),
      updateColumns: updateColumns?.call(Inspection.t),
      updateWhere: updateWhere?.call(Inspection.t),
      transaction: transaction,
    );
  }

  /// Updates all [Inspection]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Inspection>> update(
    _is.DatabaseSession session,
    List<Inspection> rows, {
    _is.ColumnSelections<InspectionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Inspection>(
      rows,
      columns: columns?.call(Inspection.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Inspection]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Inspection> updateRow(
    _is.DatabaseSession session,
    Inspection row, {
    _is.ColumnSelections<InspectionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Inspection>(
      row,
      columns: columns?.call(Inspection.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Inspection] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Inspection?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<InspectionUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Inspection>(
      id,
      columnValues: columnValues(Inspection.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Inspection]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Inspection>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<InspectionUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<InspectionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InspectionTable>? orderBy,
    _is.OrderByListBuilder<InspectionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Inspection>(
      columnValues: columnValues(Inspection.t.updateTable),
      where: where(Inspection.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Inspection.t),
      orderByList: orderByList?.call(Inspection.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Inspection]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Inspection>> delete(
    _is.DatabaseSession session,
    List<Inspection> rows, {
    _is.OrderByBuilder<InspectionTable>? orderBy,
    _is.OrderByListBuilder<InspectionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Inspection>(
      rows,
      orderBy: orderBy?.call(Inspection.t),
      orderByList: orderByList?.call(Inspection.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Inspection].
  Future<Inspection> deleteRow(
    _is.DatabaseSession session,
    Inspection row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Inspection>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Inspection>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<InspectionTable> where,
    _is.OrderByBuilder<InspectionTable>? orderBy,
    _is.OrderByListBuilder<InspectionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Inspection>(
      where: where(Inspection.t),
      orderBy: orderBy?.call(Inspection.t),
      orderByList: orderByList?.call(Inspection.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InspectionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Inspection>(
      where: where?.call(Inspection.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Inspection] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<InspectionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Inspection>(
      where: where(Inspection.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class InspectionAttachRowRepository {
  const InspectionAttachRowRepository._();

  /// Creates a relation between the given [Inspection] and [Workshop]
  /// by setting the [Inspection]'s foreign key `workshopId` to refer to the [Workshop].
  Future<void> workshop(
    _is.DatabaseSession session,
    Inspection inspection,
    _if1e96m2.Workshop workshop, {
    _is.Transaction? transaction,
  }) async {
    if (inspection.id == null) {
      throw ArgumentError.notNull('inspection.id');
    }
    if (workshop.id == null) {
      throw ArgumentError.notNull('workshop.id');
    }

    var $inspection = inspection.copyWith(workshopId: workshop.id);
    await session.db.updateRow<Inspection>(
      $inspection,
      columns: [Inspection.t.workshopId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [Inspection] and [InspectorProfile]
  /// by setting the [Inspection]'s foreign key `inspectorId` to refer to the [InspectorProfile].
  Future<void> inspector(
    _is.DatabaseSession session,
    Inspection inspection,
    _ihuy7w29.InspectorProfile inspector, {
    _is.Transaction? transaction,
  }) async {
    if (inspection.id == null) {
      throw ArgumentError.notNull('inspection.id');
    }
    if (inspector.id == null) {
      throw ArgumentError.notNull('inspector.id');
    }

    var $inspection = inspection.copyWith(inspectorId: inspector.id);
    await session.db.updateRow<Inspection>(
      $inspection,
      columns: [Inspection.t.inspectorId],
      transaction: transaction,
    );
  }
}
