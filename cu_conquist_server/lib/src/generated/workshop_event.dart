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
import 'package:serverpod/serverpod.dart' as _is;

abstract class WorkshopEvent
    implements _is.SerializableModel, _is.ProtocolSerialization {
  WorkshopEvent._({
    required this.inspectionId,
    required this.eventType,
  });

  factory WorkshopEvent({
    required int inspectionId,
    required String eventType,
  }) = _WorkshopEventImpl;

  factory WorkshopEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return WorkshopEvent(
      inspectionId: jsonSerialization['inspectionId'] as int,
      eventType: jsonSerialization['eventType'] as String,
    );
  }

  int inspectionId;

  String eventType;

  /// Returns a shallow copy of this [WorkshopEvent]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  WorkshopEvent copyWith({
    int? inspectionId,
    String? eventType,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WorkshopEvent',
      'inspectionId': inspectionId,
      'eventType': eventType,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WorkshopEvent',
      'inspectionId': inspectionId,
      'eventType': eventType,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _WorkshopEventImpl extends WorkshopEvent {
  _WorkshopEventImpl({
    required int inspectionId,
    required String eventType,
  }) : super._(
         inspectionId: inspectionId,
         eventType: eventType,
       );

  /// Returns a shallow copy of this [WorkshopEvent]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  WorkshopEvent copyWith({
    int? inspectionId,
    String? eventType,
  }) {
    return WorkshopEvent(
      inspectionId: inspectionId ?? this.inspectionId,
      eventType: eventType ?? this.eventType,
    );
  }
}
