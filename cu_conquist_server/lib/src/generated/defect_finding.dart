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
import 'defect_category.dart' as _ipbnnhsr;
import 'inspection.dart' as _iuwlgp2x;
import 'severity_level.dart' as _ifqynyy2;

abstract class DefectFinding
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _i09i8d24.Protocol().deserialize<_iuwlgp2x.Inspection>(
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
          : _is.BoolJsonExtension.fromJson(jsonSerialization['confirmed']),
      note: jsonSerialization['note'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = DefectFindingTable();

  static const db = DefectFindingRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [DefectFinding]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static DefectFindingInclude include({
    _iuwlgp2x.InspectionInclude? inspection,
  }) {
    return DefectFindingInclude._(inspection: inspection);
  }

  static DefectFindingIncludeList includeList({
    _is.WhereExpressionBuilder<DefectFindingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DefectFindingTable>? orderBy,
    _is.OrderByListBuilder<DefectFindingTable>? orderByList,
    DefectFindingInclude? include,
  }) {
    return DefectFindingIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DefectFinding.t),
      orderByList: orderByList?.call(DefectFinding.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedDefectFinding$inspection extends _is.UndefinedSentinel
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
  @_is.useResult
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
      inspection: inspection is _is.UndefinedSentinel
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

class DefectFindingUpdateTable extends _is.UpdateTable<DefectFindingTable> {
  DefectFindingUpdateTable(super.table);

  _is.ColumnValue<int, int> inspectionId(int value) => _is.ColumnValue(
    table.inspectionId,
    value,
  );

  _is.ColumnValue<_ipbnnhsr.DefectCategory, _ipbnnhsr.DefectCategory> category(
    _ipbnnhsr.DefectCategory value,
  ) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<_ifqynyy2.SeverityLevel, _ifqynyy2.SeverityLevel> severity(
    _ifqynyy2.SeverityLevel value,
  ) => _is.ColumnValue(
    table.severity,
    value,
  );

  _is.ColumnValue<double, double> confidence(double? value) => _is.ColumnValue(
    table.confidence,
    value,
  );

  _is.ColumnValue<double, double> boxX(double value) => _is.ColumnValue(
    table.boxX,
    value,
  );

  _is.ColumnValue<double, double> boxY(double value) => _is.ColumnValue(
    table.boxY,
    value,
  );

  _is.ColumnValue<double, double> boxWidth(double value) => _is.ColumnValue(
    table.boxWidth,
    value,
  );

  _is.ColumnValue<double, double> boxHeight(double value) => _is.ColumnValue(
    table.boxHeight,
    value,
  );

  _is.ColumnValue<String, String> source(String value) => _is.ColumnValue(
    table.source,
    value,
  );

  _is.ColumnValue<bool, bool> confirmed(bool value) => _is.ColumnValue(
    table.confirmed,
    value,
  );

  _is.ColumnValue<String, String> note(String? value) => _is.ColumnValue(
    table.note,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class DefectFindingTable extends _is.Table<int?> {
  DefectFindingTable({super.tableRelation})
    : super(tableName: 'defect_finding') {
    updateTable = DefectFindingUpdateTable(this);
    inspectionId = _is.ColumnInt(
      'inspectionId',
      this,
    );
    category = _is.ColumnEnum(
      'category',
      this,
      _is.EnumSerialization.byName,
    );
    severity = _is.ColumnEnum(
      'severity',
      this,
      _is.EnumSerialization.byName,
    );
    confidence = _is.ColumnDouble(
      'confidence',
      this,
    );
    boxX = _is.ColumnDouble(
      'boxX',
      this,
    );
    boxY = _is.ColumnDouble(
      'boxY',
      this,
    );
    boxWidth = _is.ColumnDouble(
      'boxWidth',
      this,
    );
    boxHeight = _is.ColumnDouble(
      'boxHeight',
      this,
    );
    source = _is.ColumnString(
      'source',
      this,
      hasDefault: true,
    );
    confirmed = _is.ColumnBool(
      'confirmed',
      this,
      hasDefault: true,
    );
    note = _is.ColumnString(
      'note',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final DefectFindingUpdateTable updateTable;

  late final _is.ColumnInt inspectionId;

  _iuwlgp2x.InspectionTable? _inspection;

  late final _is.ColumnEnum<_ipbnnhsr.DefectCategory> category;

  late final _is.ColumnEnum<_ifqynyy2.SeverityLevel> severity;

  late final _is.ColumnDouble confidence;

  late final _is.ColumnDouble boxX;

  late final _is.ColumnDouble boxY;

  late final _is.ColumnDouble boxWidth;

  late final _is.ColumnDouble boxHeight;

  late final _is.ColumnString source;

  late final _is.ColumnBool confirmed;

  late final _is.ColumnString note;

  late final _is.ColumnDateTime createdAt;

  _iuwlgp2x.InspectionTable get inspection {
    if (_inspection != null) return _inspection!;
    _inspection = _is.createRelationTable(
      relationFieldName: 'inspection',
      field: DefectFinding.t.inspectionId,
      foreignField: _iuwlgp2x.Inspection.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iuwlgp2x.InspectionTable(tableRelation: foreignTableRelation),
    );
    return _inspection!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    inspectionId,
    category,
    severity,
    confidence,
    boxX,
    boxY,
    boxWidth,
    boxHeight,
    source,
    confirmed,
    note,
    createdAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'inspection') {
      return inspection;
    }
    return null;
  }
}

class DefectFindingInclude extends _is.IncludeObject {
  DefectFindingInclude._({_iuwlgp2x.InspectionInclude? inspection}) {
    _inspection = inspection;
  }

  _iuwlgp2x.InspectionInclude? _inspection;

  @override
  Map<String, _is.Include?> get includes => {'inspection': _inspection};

  @override
  _is.Table<int?> get table => DefectFinding.t;
}

class DefectFindingIncludeList extends _is.IncludeList {
  DefectFindingIncludeList._({
    _is.WhereExpressionBuilder<DefectFindingTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(DefectFinding.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => DefectFinding.t;
}

class DefectFindingRepository {
  const DefectFindingRepository._();

  final attachRow = const DefectFindingAttachRowRepository._();

  /// Returns a list of [DefectFinding]s matching the given query parameters.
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
  Future<List<DefectFinding>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DefectFindingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DefectFindingTable>? orderBy,
    _is.OrderByListBuilder<DefectFindingTable>? orderByList,
    _is.Transaction? transaction,
    DefectFindingInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<DefectFinding>(
      where: where?.call(DefectFinding.t),
      orderBy: orderBy?.call(DefectFinding.t),
      orderByList: orderByList?.call(DefectFinding.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [DefectFinding]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `DefectFinding.t`.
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
  _ida.Stream<List<DefectFinding>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DefectFindingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DefectFindingTable>? orderBy,
    _is.OrderByListBuilder<DefectFindingTable>? orderByList,
    DefectFindingInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<DefectFinding>(
      where: where?.call(DefectFinding.t),
      orderBy: orderBy?.call(DefectFinding.t),
      orderByList: orderByList?.call(DefectFinding.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [DefectFinding] matching the given query parameters.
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
  Future<DefectFinding?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DefectFindingTable>? where,
    int? offset,
    _is.OrderByBuilder<DefectFindingTable>? orderBy,
    _is.OrderByListBuilder<DefectFindingTable>? orderByList,
    _is.Transaction? transaction,
    DefectFindingInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<DefectFinding>(
      where: where?.call(DefectFinding.t),
      orderBy: orderBy?.call(DefectFinding.t),
      orderByList: orderByList?.call(DefectFinding.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [DefectFinding] by its [id] or null if no such row exists.
  Future<DefectFinding?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    DefectFindingInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<DefectFinding>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [DefectFinding]s in the list and returns the inserted rows.
  ///
  /// The returned [DefectFinding]s will have their `id` fields set.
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
  Future<List<DefectFinding>> insert(
    _is.DatabaseSession session,
    List<DefectFinding> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<DefectFinding>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [DefectFinding] and returns the inserted row.
  ///
  /// The returned [DefectFinding] will have its `id` field set.
  Future<DefectFinding> insertRow(
    _is.DatabaseSession session,
    DefectFinding row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<DefectFinding>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [DefectFinding]s in the list and returns the resulting rows.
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
  /// The returned [DefectFinding]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DefectFinding>> upsert(
    _is.DatabaseSession session,
    List<DefectFinding> rows, {
    required _is.ColumnSelections<DefectFindingTable> conflictColumns,
    _is.ColumnSelections<DefectFindingTable>? updateColumns,
    _is.WhereExpressionBuilder<DefectFindingTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<DefectFinding>(
      rows,
      conflictColumns: conflictColumns(DefectFinding.t),
      updateColumns: updateColumns?.call(DefectFinding.t),
      updateWhere: updateWhere?.call(DefectFinding.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [DefectFinding] and returns the resulting row.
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
  /// The returned [DefectFinding] will have its `id` field set.
  Future<DefectFinding?> upsertRow(
    _is.DatabaseSession session,
    DefectFinding row, {
    required _is.ColumnSelections<DefectFindingTable> conflictColumns,
    _is.ColumnSelections<DefectFindingTable>? updateColumns,
    _is.WhereExpressionBuilder<DefectFindingTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<DefectFinding>(
      row,
      conflictColumns: conflictColumns(DefectFinding.t),
      updateColumns: updateColumns?.call(DefectFinding.t),
      updateWhere: updateWhere?.call(DefectFinding.t),
      transaction: transaction,
    );
  }

  /// Updates all [DefectFinding]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DefectFinding>> update(
    _is.DatabaseSession session,
    List<DefectFinding> rows, {
    _is.ColumnSelections<DefectFindingTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<DefectFinding>(
      rows,
      columns: columns?.call(DefectFinding.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [DefectFinding]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<DefectFinding> updateRow(
    _is.DatabaseSession session,
    DefectFinding row, {
    _is.ColumnSelections<DefectFindingTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<DefectFinding>(
      row,
      columns: columns?.call(DefectFinding.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DefectFinding] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<DefectFinding?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<DefectFindingUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<DefectFinding>(
      id,
      columnValues: columnValues(DefectFinding.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [DefectFinding]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DefectFinding>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<DefectFindingUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<DefectFindingTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DefectFindingTable>? orderBy,
    _is.OrderByListBuilder<DefectFindingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<DefectFinding>(
      columnValues: columnValues(DefectFinding.t.updateTable),
      where: where(DefectFinding.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DefectFinding.t),
      orderByList: orderByList?.call(DefectFinding.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [DefectFinding]s in the list and returns the deleted rows.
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
  Future<List<DefectFinding>> delete(
    _is.DatabaseSession session,
    List<DefectFinding> rows, {
    _is.OrderByBuilder<DefectFindingTable>? orderBy,
    _is.OrderByListBuilder<DefectFindingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<DefectFinding>(
      rows,
      orderBy: orderBy?.call(DefectFinding.t),
      orderByList: orderByList?.call(DefectFinding.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [DefectFinding].
  Future<DefectFinding> deleteRow(
    _is.DatabaseSession session,
    DefectFinding row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<DefectFinding>(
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
  Future<List<DefectFinding>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DefectFindingTable> where,
    _is.OrderByBuilder<DefectFindingTable>? orderBy,
    _is.OrderByListBuilder<DefectFindingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<DefectFinding>(
      where: where(DefectFinding.t),
      orderBy: orderBy?.call(DefectFinding.t),
      orderByList: orderByList?.call(DefectFinding.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DefectFindingTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<DefectFinding>(
      where: where?.call(DefectFinding.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [DefectFinding] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DefectFindingTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<DefectFinding>(
      where: where(DefectFinding.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class DefectFindingAttachRowRepository {
  const DefectFindingAttachRowRepository._();

  /// Creates a relation between the given [DefectFinding] and [Inspection]
  /// by setting the [DefectFinding]'s foreign key `inspectionId` to refer to the [Inspection].
  Future<void> inspection(
    _is.DatabaseSession session,
    DefectFinding defectFinding,
    _iuwlgp2x.Inspection inspection, {
    _is.Transaction? transaction,
  }) async {
    if (defectFinding.id == null) {
      throw ArgumentError.notNull('defectFinding.id');
    }
    if (inspection.id == null) {
      throw ArgumentError.notNull('inspection.id');
    }

    var $defectFinding = defectFinding.copyWith(inspectionId: inspection.id);
    await session.db.updateRow<DefectFinding>(
      $defectFinding,
      columns: [DefectFinding.t.inspectionId],
      transaction: transaction,
    );
  }
}
