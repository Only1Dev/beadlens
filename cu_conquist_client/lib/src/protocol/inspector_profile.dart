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
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'inspector_role.dart' as _ieru4qmx;
import 'workshop.dart' as _if1e96m2;

abstract class InspectorProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    int? workshopId,
    _if1e96m2.Workshop? workshop,
    required String displayName,
    _ieru4qmx.InspectorRole? role,
    DateTime? createdAt,
  }) = _InspectorProfileImpl;

  factory InspectorProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return InspectorProfile(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _ihtefkgx.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['authUser'],
            ),
      workshopId: jsonSerialization['workshopId'] as int?,
      workshop: jsonSerialization['workshop'] == null
          ? null
          : _ihtefkgx.Protocol().deserialize<_if1e96m2.Workshop>(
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
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue authUserId;

  _iacc.AuthUser? authUser;

  int? workshopId;

  _if1e96m2.Workshop? workshop;

  String displayName;

  _ieru4qmx.InspectorRole role;

  DateTime createdAt;

  /// Returns a shallow copy of this [InspectorProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  InspectorProfile copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedInspectorProfile$authUser(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedInspectorProfile$authUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedInspectorProfile$authUser();
}

class _UndefinedInspectorProfile$workshop extends _isc.UndefinedSentinel
    implements _if1e96m2.Workshop {
  const _UndefinedInspectorProfile$workshop();
}

class _InspectorProfileImpl extends InspectorProfile {
  _InspectorProfileImpl({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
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
  @_isc.useResult
  @override
  InspectorProfile copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedInspectorProfile$authUser(),
    Object? workshopId = _Undefined,
    _if1e96m2.Workshop? workshop = const _UndefinedInspectorProfile$workshop(),
    String? displayName,
    _ieru4qmx.InspectorRole? role,
    DateTime? createdAt,
  }) {
    return InspectorProfile(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _isc.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      workshopId: workshopId is int? ? workshopId : this.workshopId,
      workshop: workshop is _isc.UndefinedSentinel
          ? this.workshop?.copyWith()
          : workshop,
      displayName: displayName ?? this.displayName,
      role: role ?? this.role,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
