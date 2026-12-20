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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

abstract class Workshop
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Workshop._({
    this.id,
    required this.name,
    required this.joinCode,
    required this.createdByAuthUserId,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory Workshop({
    int? id,
    required String name,
    required String joinCode,
    required _is.UuidValue createdByAuthUserId,
    DateTime? createdAt,
  }) = _WorkshopImpl;

  factory Workshop.fromJson(Map<String, dynamic> jsonSerialization) {
    return Workshop(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      joinCode: jsonSerialization['joinCode'] as String,
      createdByAuthUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['createdByAuthUserId'],
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = WorkshopTable();

  static const db = WorkshopRepository._();

  @override
  int? id;

  String name;

  String joinCode;

  _is.UuidValue createdByAuthUserId;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Workshop]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Workshop copyWith({
    int? id,
    String? name,
    String? joinCode,
    _is.UuidValue? createdByAuthUserId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Workshop',
      if (id != null) 'id': id,
      'name': name,
      'joinCode': joinCode,
      'createdByAuthUserId': createdByAuthUserId.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Workshop',
      if (id != null) 'id': id,
      'name': name,
      'joinCode': joinCode,
      'createdByAuthUserId': createdByAuthUserId.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static WorkshopInclude include() {
    return WorkshopInclude._();
  }

  static WorkshopIncludeList includeList({
    _is.WhereExpressionBuilder<WorkshopTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WorkshopTable>? orderBy,
    _is.OrderByListBuilder<WorkshopTable>? orderByList,
    WorkshopInclude? include,
  }) {
    return WorkshopIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Workshop.t),
      orderByList: orderByList?.call(Workshop.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WorkshopImpl extends Workshop {
  _WorkshopImpl({
    int? id,
    required String name,
    required String joinCode,
    required _is.UuidValue createdByAuthUserId,
    DateTime? createdAt,
  }) : super._(
         id: id,
         name: name,
         joinCode: joinCode,
         createdByAuthUserId: createdByAuthUserId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Workshop]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Workshop copyWith({
    Object? id = _Undefined,
    String? name,
    String? joinCode,
    _is.UuidValue? createdByAuthUserId,
    DateTime? createdAt,
  }) {
    return Workshop(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      joinCode: joinCode ?? this.joinCode,
      createdByAuthUserId: createdByAuthUserId ?? this.createdByAuthUserId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class WorkshopUpdateTable extends _is.UpdateTable<WorkshopTable> {
  WorkshopUpdateTable(super.table);

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> joinCode(String value) => _is.ColumnValue(
    table.joinCode,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> createdByAuthUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.createdByAuthUserId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class WorkshopTable extends _is.Table<int?> {
  WorkshopTable({super.tableRelation}) : super(tableName: 'workshop') {
    updateTable = WorkshopUpdateTable(this);
    name = _is.ColumnString(
      'name',
      this,
    );
    joinCode = _is.ColumnString(
      'joinCode',
      this,
    );
    createdByAuthUserId = _is.ColumnUuid(
      'createdByAuthUserId',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final WorkshopUpdateTable updateTable;

  late final _is.ColumnString name;

  late final _is.ColumnString joinCode;

  late final _is.ColumnUuid createdByAuthUserId;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    name,
    joinCode,
    createdByAuthUserId,
    createdAt,
  ];
}

class WorkshopInclude extends _is.IncludeObject {
  WorkshopInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Workshop.t;
}

class WorkshopIncludeList extends _is.IncludeList {
  WorkshopIncludeList._({
    _is.WhereExpressionBuilder<WorkshopTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Workshop.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Workshop.t;
}

class WorkshopRepository {
  const WorkshopRepository._();

  /// Returns a list of [Workshop]s matching the given query parameters.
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
  Future<List<Workshop>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WorkshopTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WorkshopTable>? orderBy,
    _is.OrderByListBuilder<WorkshopTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Workshop>(
      where: where?.call(Workshop.t),
      orderBy: orderBy?.call(Workshop.t),
      orderByList: orderByList?.call(Workshop.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Workshop]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Workshop.t`.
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
  _ida.Stream<List<Workshop>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WorkshopTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WorkshopTable>? orderBy,
    _is.OrderByListBuilder<WorkshopTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Workshop>(
      where: where?.call(Workshop.t),
      orderBy: orderBy?.call(Workshop.t),
      orderByList: orderByList?.call(Workshop.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Workshop] matching the given query parameters.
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
  Future<Workshop?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WorkshopTable>? where,
    int? offset,
    _is.OrderByBuilder<WorkshopTable>? orderBy,
    _is.OrderByListBuilder<WorkshopTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Workshop>(
      where: where?.call(Workshop.t),
      orderBy: orderBy?.call(Workshop.t),
      orderByList: orderByList?.call(Workshop.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Workshop] by its [id] or null if no such row exists.
  Future<Workshop?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Workshop>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Workshop]s in the list and returns the inserted rows.
  ///
  /// The returned [Workshop]s will have their `id` fields set.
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
  Future<List<Workshop>> insert(
    _is.DatabaseSession session,
    List<Workshop> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Workshop>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Workshop] and returns the inserted row.
  ///
  /// The returned [Workshop] will have its `id` field set.
  Future<Workshop> insertRow(
    _is.DatabaseSession session,
    Workshop row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Workshop>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Workshop]s in the list and returns the resulting rows.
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
  /// The returned [Workshop]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Workshop>> upsert(
    _is.DatabaseSession session,
    List<Workshop> rows, {
    required _is.ColumnSelections<WorkshopTable> conflictColumns,
    _is.ColumnSelections<WorkshopTable>? updateColumns,
    _is.WhereExpressionBuilder<WorkshopTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Workshop>(
      rows,
      conflictColumns: conflictColumns(Workshop.t),
      updateColumns: updateColumns?.call(Workshop.t),
      updateWhere: updateWhere?.call(Workshop.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Workshop] and returns the resulting row.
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
  /// The returned [Workshop] will have its `id` field set.
  Future<Workshop?> upsertRow(
    _is.DatabaseSession session,
    Workshop row, {
    required _is.ColumnSelections<WorkshopTable> conflictColumns,
    _is.ColumnSelections<WorkshopTable>? updateColumns,
    _is.WhereExpressionBuilder<WorkshopTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Workshop>(
      row,
      conflictColumns: conflictColumns(Workshop.t),
      updateColumns: updateColumns?.call(Workshop.t),
      updateWhere: updateWhere?.call(Workshop.t),
      transaction: transaction,
    );
  }

  /// Updates all [Workshop]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Workshop>> update(
    _is.DatabaseSession session,
    List<Workshop> rows, {
    _is.ColumnSelections<WorkshopTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Workshop>(
      rows,
      columns: columns?.call(Workshop.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Workshop]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Workshop> updateRow(
    _is.DatabaseSession session,
    Workshop row, {
    _is.ColumnSelections<WorkshopTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Workshop>(
      row,
      columns: columns?.call(Workshop.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Workshop] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Workshop?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<WorkshopUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Workshop>(
      id,
      columnValues: columnValues(Workshop.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Workshop]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Workshop>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<WorkshopUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<WorkshopTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<WorkshopTable>? orderBy,
    _is.OrderByListBuilder<WorkshopTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Workshop>(
      columnValues: columnValues(Workshop.t.updateTable),
      where: where(Workshop.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Workshop.t),
      orderByList: orderByList?.call(Workshop.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Workshop]s in the list and returns the deleted rows.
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
  Future<List<Workshop>> delete(
    _is.DatabaseSession session,
    List<Workshop> rows, {
    _is.OrderByBuilder<WorkshopTable>? orderBy,
    _is.OrderByListBuilder<WorkshopTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Workshop>(
      rows,
      orderBy: orderBy?.call(Workshop.t),
      orderByList: orderByList?.call(Workshop.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Workshop].
  Future<Workshop> deleteRow(
    _is.DatabaseSession session,
    Workshop row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Workshop>(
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
  Future<List<Workshop>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<WorkshopTable> where,
    _is.OrderByBuilder<WorkshopTable>? orderBy,
    _is.OrderByListBuilder<WorkshopTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Workshop>(
      where: where(Workshop.t),
      orderBy: orderBy?.call(Workshop.t),
      orderByList: orderByList?.call(Workshop.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<WorkshopTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Workshop>(
      where: where?.call(Workshop.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Workshop] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<WorkshopTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Workshop>(
      where: where(Workshop.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
