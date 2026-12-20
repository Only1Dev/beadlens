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

abstract class Workshop
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
    required _isc.UuidValue createdByAuthUserId,
    DateTime? createdAt,
  }) = _WorkshopImpl;

  factory Workshop.fromJson(Map<String, dynamic> jsonSerialization) {
    return Workshop(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      joinCode: jsonSerialization['joinCode'] as String,
      createdByAuthUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['createdByAuthUserId'],
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  String joinCode;

  _isc.UuidValue createdByAuthUserId;

  DateTime createdAt;

  /// Returns a shallow copy of this [Workshop]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Workshop copyWith({
    int? id,
    String? name,
    String? joinCode,
    _isc.UuidValue? createdByAuthUserId,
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WorkshopImpl extends Workshop {
  _WorkshopImpl({
    int? id,
    required String name,
    required String joinCode,
    required _isc.UuidValue createdByAuthUserId,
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
  @_isc.useResult
  @override
  Workshop copyWith({
    Object? id = _Undefined,
    String? name,
    String? joinCode,
    _isc.UuidValue? createdByAuthUserId,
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
