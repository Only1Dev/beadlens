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

abstract class UploadSession
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UploadSession._({
    required this.inspectionId,
    required this.uploadDescription,
  });

  factory UploadSession({
    required int inspectionId,
    required String uploadDescription,
  }) = _UploadSessionImpl;

  factory UploadSession.fromJson(Map<String, dynamic> jsonSerialization) {
    return UploadSession(
      inspectionId: jsonSerialization['inspectionId'] as int,
      uploadDescription: jsonSerialization['uploadDescription'] as String,
    );
  }

  int inspectionId;

  String uploadDescription;

  /// Returns a shallow copy of this [UploadSession]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UploadSession copyWith({
    int? inspectionId,
    String? uploadDescription,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UploadSession',
      'inspectionId': inspectionId,
      'uploadDescription': uploadDescription,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UploadSession',
      'inspectionId': inspectionId,
      'uploadDescription': uploadDescription,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UploadSessionImpl extends UploadSession {
  _UploadSessionImpl({
    required int inspectionId,
    required String uploadDescription,
  }) : super._(
         inspectionId: inspectionId,
         uploadDescription: uploadDescription,
       );

  /// Returns a shallow copy of this [UploadSession]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UploadSession copyWith({
    int? inspectionId,
    String? uploadDescription,
  }) {
    return UploadSession(
      inspectionId: inspectionId ?? this.inspectionId,
      uploadDescription: uploadDescription ?? this.uploadDescription,
    );
  }
}
