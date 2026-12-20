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
import 'inspector_profile.dart' as _ihuy7w29;
import 'workshop.dart' as _if1e96m2;

abstract class WorkshopContext
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  WorkshopContext._({
    required this.profile,
    required this.workshop,
    required this.members,
  });

  factory WorkshopContext({
    required _ihuy7w29.InspectorProfile profile,
    required _if1e96m2.Workshop workshop,
    required List<_ihuy7w29.InspectorProfile> members,
  }) = _WorkshopContextImpl;

  factory WorkshopContext.fromJson(Map<String, dynamic> jsonSerialization) {
    return WorkshopContext(
      profile: _ihtefkgx.Protocol().deserialize<_ihuy7w29.InspectorProfile>(
        jsonSerialization['profile'],
      ),
      workshop: _ihtefkgx.Protocol().deserialize<_if1e96m2.Workshop>(
        jsonSerialization['workshop'],
      ),
      members: _ihtefkgx.Protocol()
          .deserialize<List<_ihuy7w29.InspectorProfile>>(
            jsonSerialization['members'],
          ),
    );
  }

  _ihuy7w29.InspectorProfile profile;

  _if1e96m2.Workshop workshop;

  List<_ihuy7w29.InspectorProfile> members;

  /// Returns a shallow copy of this [WorkshopContext]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  WorkshopContext copyWith({
    _ihuy7w29.InspectorProfile? profile,
    _if1e96m2.Workshop? workshop,
    List<_ihuy7w29.InspectorProfile>? members,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WorkshopContext',
      'profile': profile.toJson(),
      'workshop': workshop.toJson(),
      'members': members.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WorkshopContext',
      'profile': profile.toJsonForProtocol(),
      'workshop': workshop.toJsonForProtocol(),
      'members': members.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _WorkshopContextImpl extends WorkshopContext {
  _WorkshopContextImpl({
    required _ihuy7w29.InspectorProfile profile,
    required _if1e96m2.Workshop workshop,
    required List<_ihuy7w29.InspectorProfile> members,
  }) : super._(
         profile: profile,
         workshop: workshop,
         members: members,
       );

  /// Returns a shallow copy of this [WorkshopContext]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  WorkshopContext copyWith({
    _ihuy7w29.InspectorProfile? profile,
    _if1e96m2.Workshop? workshop,
    List<_ihuy7w29.InspectorProfile>? members,
  }) {
    return WorkshopContext(
      profile: profile ?? this.profile.copyWith(),
      workshop: workshop ?? this.workshop.copyWith(),
      members: members ?? this.members.map((e0) => e0.copyWith()).toList(),
    );
  }
}
