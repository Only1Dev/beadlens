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
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'inspector_role.dart' as _ieru4qmx;
import 'workshop.dart' as _if1e96m2;

abstract class InspectorProfile
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  InspectorProfile._({
    this.id,
    required this.authUserId,
    this.authUser,
    this.workshopId,
    this.workshop,
    required this.displayName,
    _ieru4qmx.InspectorRole? role,
    DateTime? createdAt,
  }) : role = role ?? _ieru4qmx.InspectorRole.inspector,
       createdAt = createdAt ?? DateTime.now();

  factory InspectorProfile({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    int? workshopId,
    _if1e96m2.Workshop? workshop,
    required String displayName,
    _ieru4qmx.InspectorRole? role,
    DateTime? createdAt,
  }) = _InspectorProfileImpl;

  factory InspectorProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return InspectorProfile(
      id: jsonSerialization['id'] as int?,
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i09i8d24.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['authUser'],
            ),
      workshopId: jsonSerialization['workshopId'] as int?,
      workshop: jsonSerialization['workshop'] == null
          ? null
          : _i09i8d24.Protocol().deserialize<_if1e96m2.Workshop>(
              jsonSerialization['workshop'],
            ),
      displayName: jsonSerialization['displayName'] as String,
      role: jsonSerialization['role'] == null
          ? null
          : _ieru4qmx.InspectorRole.fromJson(
              (jsonSerialization['role'] as String),
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = InspectorProfileTable();

  static const db = InspectorProfileRepository._();

  @override
  int? id;

  _is.UuidValue authUserId;

  _iacs.AuthUser? authUser;

  int? workshopId;

  _if1e96m2.Workshop? workshop;

  String displayName;

  _ieru4qmx.InspectorRole role;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [InspectorProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  InspectorProfile copyWith({
    int? id,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedInspectorProfile$authUser(),
    int? workshopId,
    _if1e96m2.Workshop? workshop = const _UndefinedInspectorProfile$workshop(),
    String? displayName,
    _ieru4qmx.InspectorRole? role,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'InspectorProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      if (workshopId != null) 'workshopId': workshopId,
      if (workshop != null) 'workshop': workshop?.toJson(),
      'displayName': displayName,
      'role': role.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'InspectorProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      if (workshopId != null) 'workshopId': workshopId,
      if (workshop != null) 'workshop': workshop?.toJsonForProtocol(),
      'displayName': displayName,
      'role': role.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static InspectorProfileInclude include({
    _iacs.AuthUserInclude? authUser,
    _if1e96m2.WorkshopInclude? workshop,
  }) {
    return InspectorProfileInclude._(
      authUser: authUser,
      workshop: workshop,
    );
  }

  static InspectorProfileIncludeList includeList({
    _is.WhereExpressionBuilder<InspectorProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InspectorProfileTable>? orderBy,
    _is.OrderByListBuilder<InspectorProfileTable>? orderByList,
    InspectorProfileInclude? include,
  }) {
    return InspectorProfileIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(InspectorProfile.t),
      orderByList: orderByList?.call(InspectorProfile.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedInspectorProfile$authUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedInspectorProfile$authUser();
}

class _UndefinedInspectorProfile$workshop extends _is.UndefinedSentinel
    implements _if1e96m2.Workshop {
  const _UndefinedInspectorProfile$workshop();
}

class _InspectorProfileImpl extends InspectorProfile {
  _InspectorProfileImpl({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    int? workshopId,
    _if1e96m2.Workshop? workshop,
    required String displayName,
    _ieru4qmx.InspectorRole? role,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         workshopId: workshopId,
         workshop: workshop,
         displayName: displayName,
         role: role,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [InspectorProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  InspectorProfile copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedInspectorProfile$authUser(),
    Object? workshopId = _Undefined,
    _if1e96m2.Workshop? workshop = const _UndefinedInspectorProfile$workshop(),
    String? displayName,
    _ieru4qmx.InspectorRole? role,
    DateTime? createdAt,
  }) {
    return InspectorProfile(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _is.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      workshopId: workshopId is int? ? workshopId : this.workshopId,
      workshop: workshop is _is.UndefinedSentinel
          ? this.workshop?.copyWith()
          : workshop,
      displayName: displayName ?? this.displayName,
      role: role ?? this.role,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class InspectorProfileUpdateTable
    extends _is.UpdateTable<InspectorProfileTable> {
  InspectorProfileUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<int, int> workshopId(int? value) => _is.ColumnValue(
    table.workshopId,
    value,
  );

  _is.ColumnValue<String, String> displayName(String value) => _is.ColumnValue(
    table.displayName,
    value,
  );

  _is.ColumnValue<_ieru4qmx.InspectorRole, _ieru4qmx.InspectorRole> role(
    _ieru4qmx.InspectorRole value,
  ) => _is.ColumnValue(
    table.role,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class InspectorProfileTable extends _is.Table<int?> {
  InspectorProfileTable({super.tableRelation})
    : super(tableName: 'inspector_profile') {
    updateTable = InspectorProfileUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    workshopId = _is.ColumnInt(
      'workshopId',
      this,
    );
    displayName = _is.ColumnString(
      'displayName',
      this,
    );
    role = _is.ColumnEnum(
      'role',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final InspectorProfileUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  _iacs.AuthUserTable? _authUser;

  late final _is.ColumnInt workshopId;

  _if1e96m2.WorkshopTable? _workshop;

  late final _is.ColumnString displayName;

  late final _is.ColumnEnum<_ieru4qmx.InspectorRole> role;

  late final _is.ColumnDateTime createdAt;

  _iacs.AuthUserTable get authUser {
    if (_authUser != null) return _authUser!;
    _authUser = _is.createRelationTable(
      relationFieldName: 'authUser',
      field: InspectorProfile.t.authUserId,
      foreignField: _iacs.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iacs.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _authUser!;
  }

  _if1e96m2.WorkshopTable get workshop {
    if (_workshop != null) return _workshop!;
    _workshop = _is.createRelationTable(
      relationFieldName: 'workshop',
      field: InspectorProfile.t.workshopId,
      foreignField: _if1e96m2.Workshop.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _if1e96m2.WorkshopTable(tableRelation: foreignTableRelation),
    );
    return _workshop!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    workshopId,
    displayName,
    role,
    createdAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'authUser') {
      return authUser;
    }
    if (relationField == 'workshop') {
      return workshop;
    }
    return null;
  }
}

class InspectorProfileInclude extends _is.IncludeObject {
  InspectorProfileInclude._({
    _iacs.AuthUserInclude? authUser,
    _if1e96m2.WorkshopInclude? workshop,
  }) {
    _authUser = authUser;
    _workshop = workshop;
  }

  _iacs.AuthUserInclude? _authUser;

  _if1e96m2.WorkshopInclude? _workshop;

  @override
  Map<String, _is.Include?> get includes => {
    'authUser': _authUser,
    'workshop': _workshop,
  };

  @override
  _is.Table<int?> get table => InspectorProfile.t;
}

class InspectorProfileIncludeList extends _is.IncludeList {
  InspectorProfileIncludeList._({
    _is.WhereExpressionBuilder<InspectorProfileTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(InspectorProfile.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => InspectorProfile.t;
}

class InspectorProfileRepository {
  const InspectorProfileRepository._();

  final attachRow = const InspectorProfileAttachRowRepository._();

  final detachRow = const InspectorProfileDetachRowRepository._();

  /// Returns a list of [InspectorProfile]s matching the given query parameters.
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
  Future<List<InspectorProfile>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InspectorProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InspectorProfileTable>? orderBy,
    _is.OrderByListBuilder<InspectorProfileTable>? orderByList,
    _is.Transaction? transaction,
    InspectorProfileInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<InspectorProfile>(
      where: where?.call(InspectorProfile.t),
      orderBy: orderBy?.call(InspectorProfile.t),
      orderByList: orderByList?.call(InspectorProfile.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [InspectorProfile]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `InspectorProfile.t`.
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
  _ida.Stream<List<InspectorProfile>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InspectorProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InspectorProfileTable>? orderBy,
    _is.OrderByListBuilder<InspectorProfileTable>? orderByList,
    InspectorProfileInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<InspectorProfile>(
      where: where?.call(InspectorProfile.t),
      orderBy: orderBy?.call(InspectorProfile.t),
      orderByList: orderByList?.call(InspectorProfile.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [InspectorProfile] matching the given query parameters.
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
  Future<InspectorProfile?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InspectorProfileTable>? where,
    int? offset,
    _is.OrderByBuilder<InspectorProfileTable>? orderBy,
    _is.OrderByListBuilder<InspectorProfileTable>? orderByList,
    _is.Transaction? transaction,
    InspectorProfileInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<InspectorProfile>(
      where: where?.call(InspectorProfile.t),
      orderBy: orderBy?.call(InspectorProfile.t),
      orderByList: orderByList?.call(InspectorProfile.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [InspectorProfile] by its [id] or null if no such row exists.
  Future<InspectorProfile?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    InspectorProfileInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<InspectorProfile>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [InspectorProfile]s in the list and returns the inserted rows.
  ///
  /// The returned [InspectorProfile]s will have their `id` fields set.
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
  Future<List<InspectorProfile>> insert(
    _is.DatabaseSession session,
    List<InspectorProfile> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<InspectorProfile>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [InspectorProfile] and returns the inserted row.
  ///
  /// The returned [InspectorProfile] will have its `id` field set.
  Future<InspectorProfile> insertRow(
    _is.DatabaseSession session,
    InspectorProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<InspectorProfile>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [InspectorProfile]s in the list and returns the resulting rows.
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
  /// The returned [InspectorProfile]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<InspectorProfile>> upsert(
    _is.DatabaseSession session,
    List<InspectorProfile> rows, {
    required _is.ColumnSelections<InspectorProfileTable> conflictColumns,
    _is.ColumnSelections<InspectorProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<InspectorProfileTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<InspectorProfile>(
      rows,
      conflictColumns: conflictColumns(InspectorProfile.t),
      updateColumns: updateColumns?.call(InspectorProfile.t),
      updateWhere: updateWhere?.call(InspectorProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [InspectorProfile] and returns the resulting row.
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
  /// The returned [InspectorProfile] will have its `id` field set.
  Future<InspectorProfile?> upsertRow(
    _is.DatabaseSession session,
    InspectorProfile row, {
    required _is.ColumnSelections<InspectorProfileTable> conflictColumns,
    _is.ColumnSelections<InspectorProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<InspectorProfileTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<InspectorProfile>(
      row,
      conflictColumns: conflictColumns(InspectorProfile.t),
      updateColumns: updateColumns?.call(InspectorProfile.t),
      updateWhere: updateWhere?.call(InspectorProfile.t),
      transaction: transaction,
    );
  }

  /// Updates all [InspectorProfile]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<InspectorProfile>> update(
    _is.DatabaseSession session,
    List<InspectorProfile> rows, {
    _is.ColumnSelections<InspectorProfileTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<InspectorProfile>(
      rows,
      columns: columns?.call(InspectorProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [InspectorProfile]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<InspectorProfile> updateRow(
    _is.DatabaseSession session,
    InspectorProfile row, {
    _is.ColumnSelections<InspectorProfileTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<InspectorProfile>(
      row,
      columns: columns?.call(InspectorProfile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [InspectorProfile] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<InspectorProfile?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<InspectorProfileUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<InspectorProfile>(
      id,
      columnValues: columnValues(InspectorProfile.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [InspectorProfile]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<InspectorProfile>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<InspectorProfileUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<InspectorProfileTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<InspectorProfileTable>? orderBy,
    _is.OrderByListBuilder<InspectorProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<InspectorProfile>(
      columnValues: columnValues(InspectorProfile.t.updateTable),
      where: where(InspectorProfile.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(InspectorProfile.t),
      orderByList: orderByList?.call(InspectorProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [InspectorProfile]s in the list and returns the deleted rows.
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
  Future<List<InspectorProfile>> delete(
    _is.DatabaseSession session,
    List<InspectorProfile> rows, {
    _is.OrderByBuilder<InspectorProfileTable>? orderBy,
    _is.OrderByListBuilder<InspectorProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<InspectorProfile>(
      rows,
      orderBy: orderBy?.call(InspectorProfile.t),
      orderByList: orderByList?.call(InspectorProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [InspectorProfile].
  Future<InspectorProfile> deleteRow(
    _is.DatabaseSession session,
    InspectorProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<InspectorProfile>(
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
  Future<List<InspectorProfile>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<InspectorProfileTable> where,
    _is.OrderByBuilder<InspectorProfileTable>? orderBy,
    _is.OrderByListBuilder<InspectorProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<InspectorProfile>(
      where: where(InspectorProfile.t),
      orderBy: orderBy?.call(InspectorProfile.t),
      orderByList: orderByList?.call(InspectorProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<InspectorProfileTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<InspectorProfile>(
      where: where?.call(InspectorProfile.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [InspectorProfile] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<InspectorProfileTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<InspectorProfile>(
      where: where(InspectorProfile.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class InspectorProfileAttachRowRepository {
  const InspectorProfileAttachRowRepository._();

  /// Creates a relation between the given [InspectorProfile] and [AuthUser]
  /// by setting the [InspectorProfile]'s foreign key `authUserId` to refer to the [AuthUser].
  Future<void> authUser(
    _is.DatabaseSession session,
    InspectorProfile inspectorProfile,
    _iacs.AuthUser authUser, {
    _is.Transaction? transaction,
  }) async {
    if (inspectorProfile.id == null) {
      throw ArgumentError.notNull('inspectorProfile.id');
    }
    if (authUser.id == null) {
      throw ArgumentError.notNull('authUser.id');
    }

    var $inspectorProfile = inspectorProfile.copyWith(authUserId: authUser.id);
    await session.db.updateRow<InspectorProfile>(
      $inspectorProfile,
      columns: [InspectorProfile.t.authUserId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [InspectorProfile] and [Workshop]
  /// by setting the [InspectorProfile]'s foreign key `workshopId` to refer to the [Workshop].
  Future<void> workshop(
    _is.DatabaseSession session,
    InspectorProfile inspectorProfile,
    _if1e96m2.Workshop workshop, {
    _is.Transaction? transaction,
  }) async {
    if (inspectorProfile.id == null) {
      throw ArgumentError.notNull('inspectorProfile.id');
    }
    if (workshop.id == null) {
      throw ArgumentError.notNull('workshop.id');
    }

    var $inspectorProfile = inspectorProfile.copyWith(workshopId: workshop.id);
    await session.db.updateRow<InspectorProfile>(
      $inspectorProfile,
      columns: [InspectorProfile.t.workshopId],
      transaction: transaction,
    );
  }
}

class InspectorProfileDetachRowRepository {
  const InspectorProfileDetachRowRepository._();

  /// Detaches the relation between this [InspectorProfile] and the [Workshop] set in `workshop`
  /// by setting the [InspectorProfile]'s foreign key `workshopId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> workshop(
    _is.DatabaseSession session,
    InspectorProfile inspectorProfile, {
    _is.Transaction? transaction,
  }) async {
    if (inspectorProfile.id == null) {
      throw ArgumentError.notNull('inspectorProfile.id');
    }

    var $inspectorProfile = inspectorProfile.copyWith(workshopId: null);
    await session.db.updateRow<InspectorProfile>(
      $inspectorProfile,
      columns: [InspectorProfile.t.workshopId],
      transaction: transaction,
    );
  }
}
