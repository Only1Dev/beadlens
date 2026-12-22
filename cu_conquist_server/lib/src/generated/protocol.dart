/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:cu_conquist_server/src/generated/inspection_detail.dart'
    as _idoz93u2;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'defect_category.dart' as _ipbnnhsr;
import 'defect_finding.dart' as _ina6hd2e;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'inspection.dart' as _iuwlgp2x;
import 'inspection_detail.dart' as _iko96ipm;
import 'inspection_exception.dart' as _i4cxch9g;
import 'inspection_modality.dart' as _id93o84h;
import 'inspection_status.dart' as _io7c4zwf;
import 'inspector_profile.dart' as _ihuy7w29;
import 'inspector_role.dart' as _ieru4qmx;
import 'report_payload.dart' as _iox8xize;
import 'severity_level.dart' as _ifqynyy2;
import 'upload_session.dart' as _i2fd4g4n;
import 'workshop.dart' as _if1e96m2;
import 'workshop_context.dart' as _i0azyntu;
import 'workshop_event.dart' as _ixzgb16a;
import 'workshop_summary.dart' as _ik0pqiw0;
export 'defect_category.dart';
export 'defect_finding.dart';
export 'greetings/greeting.dart';
export 'inspection.dart';
export 'inspection_detail.dart';
export 'inspection_exception.dart';
export 'inspection_modality.dart';
export 'inspection_status.dart';
export 'inspector_profile.dart';
export 'inspector_role.dart';
export 'report_payload.dart';
export 'severity_level.dart';
export 'upload_session.dart';
export 'workshop.dart';
export 'workshop_context.dart';
export 'workshop_event.dart';
export 'workshop_summary.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_ipbnnhsr.DefectCategory>,
          _is.getType<_ina6hd2e.DefectFinding>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_iuwlgp2x.Inspection>,
          _is.getType<_iko96ipm.InspectionDetail>,
          _is.getType<_i4cxch9g.InspectionException>,
          _is.getType<_id93o84h.InspectionModality>,
          _is.getType<_io7c4zwf.InspectionStatus>,
          _is.getType<_ihuy7w29.InspectorProfile>,
          _is.getType<_ieru4qmx.InspectorRole>,
          _is.getType<_iox8xize.ReportPayload>,
          _is.getType<_ifqynyy2.SeverityLevel>,
          _is.getType<_i2fd4g4n.UploadSession>,
          _is.getType<_if1e96m2.Workshop>,
          _is.getType<_i0azyntu.WorkshopContext>,
          _is.getType<_ixzgb16a.WorkshopEvent>,
          _is.getType<_ik0pqiw0.WorkshopSummary>,
          _is.getType<_ipbnnhsr.DefectCategory?>,
          _is.getType<_ina6hd2e.DefectFinding?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_iuwlgp2x.Inspection?>,
          _is.getType<_iko96ipm.InspectionDetail?>,
          _is.getType<_i4cxch9g.InspectionException?>,
          _is.getType<_id93o84h.InspectionModality?>,
          _is.getType<_io7c4zwf.InspectionStatus?>,
          _is.getType<_ihuy7w29.InspectorProfile?>,
          _is.getType<_ieru4qmx.InspectorRole?>,
          _is.getType<_iox8xize.ReportPayload?>,
          _is.getType<_ifqynyy2.SeverityLevel?>,
          _is.getType<_i2fd4g4n.UploadSession?>,
          _is.getType<_if1e96m2.Workshop?>,
          _is.getType<_i0azyntu.WorkshopContext?>,
          _is.getType<_ixzgb16a.WorkshopEvent?>,
          _is.getType<_ik0pqiw0.WorkshopSummary?>,
          _is.getType<List<_ina6hd2e.DefectFinding>>,
          _is.getType<List<_ihuy7w29.InspectorProfile>>,
          _is.getType<Map<String, int>>,
          _is.getType<List<_iko96ipm.InspectionDetail>>,
          _is.getType<List<_idoz93u2.InspectionDetail>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'DefectCategory',
          'DefectFinding',
          'Greeting',
          'Inspection',
          'InspectionDetail',
          'InspectionException',
          'InspectionModality',
          'InspectionStatus',
          'InspectorProfile',
          'InspectorRole',
          'ReportPayload',
          'SeverityLevel',
          'UploadSession',
          'Workshop',
          'WorkshopContext',
          'WorkshopEvent',
          'WorkshopSummary',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'defect_finding',
      dartName: 'DefectFinding',
      schema: 'public',
      module: 'cu_conquist',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'inspectionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:DefectCategory',
        ),
        _isp.ColumnDefinition(
          name: 'severity',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:SeverityLevel',
        ),
        _isp.ColumnDefinition(
          name: 'confidence',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'boxX',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'boxY',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'boxWidth',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'boxHeight',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'source',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'inspector\'',
        ),
        _isp.ColumnDefinition(
          name: 'confirmed',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'note',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'defect_finding_fk_0',
          columns: ['inspectionId'],
          referenceTable: 'inspection',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'defect_finding_inspection_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'inspectionId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'inspection',
      dartName: 'Inspection',
      schema: 'public',
      module: 'cu_conquist',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'workshopId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'inspectorId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'weldTag',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'material',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'modality',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:InspectionModality',
          columnDefault: '\'visualRgb\'',
        ),
        _isp.ColumnDefinition(
          name: 'imagePath',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'imageWidth',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'imageHeight',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'tiltDegrees',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'stabilityScore',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'lightingScore',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'overallSeverity',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:SeverityLevel',
          columnDefault: '\'none\'',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:InspectionStatus',
          columnDefault: '\'uploading\'',
        ),
        _isp.ColumnDefinition(
          name: 'analysisSource',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'manual_review_fallback\'',
        ),
        _isp.ColumnDefinition(
          name: 'modelVersion',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'notes',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'reviewedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'inspection_fk_0',
          columns: ['workshopId'],
          referenceTable: 'workshop',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'inspection_fk_1',
          columns: ['inspectorId'],
          referenceTable: 'inspector_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'inspection_workshop_created_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'workshopId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'inspection_workshop_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'workshopId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'inspector_profile',
      dartName: 'InspectorProfile',
      schema: 'public',
      module: 'cu_conquist',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'workshopId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'displayName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:InspectorRole',
          columnDefault: '\'inspector\'',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'inspector_profile_fk_0',
          columns: ['authUserId'],
          referenceTable: 'serverpod_auth_core_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'inspector_profile_fk_1',
          columns: ['workshopId'],
          referenceTable: 'workshop',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'inspector_auth_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'inspector_workshop_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'workshopId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'workshop',
      dartName: 'Workshop',
      schema: 'public',
      module: 'cu_conquist',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'joinCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdByAuthUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'workshop_join_code_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'joinCode',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ipbnnhsr.DefectCategory) {
      return _ipbnnhsr.DefectCategory.fromJson(data) as T;
    }
    if (t == _ina6hd2e.DefectFinding) {
      return _ina6hd2e.DefectFinding.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _iuwlgp2x.Inspection) {
      return _iuwlgp2x.Inspection.fromJson(data) as T;
    }
    if (t == _iko96ipm.InspectionDetail) {
      return _iko96ipm.InspectionDetail.fromJson(data) as T;
    }
    if (t == _i4cxch9g.InspectionException) {
      return _i4cxch9g.InspectionException.fromJson(data) as T;
    }
    if (t == _id93o84h.InspectionModality) {
      return _id93o84h.InspectionModality.fromJson(data) as T;
    }
    if (t == _io7c4zwf.InspectionStatus) {
      return _io7c4zwf.InspectionStatus.fromJson(data) as T;
    }
    if (t == _ihuy7w29.InspectorProfile) {
      return _ihuy7w29.InspectorProfile.fromJson(data) as T;
    }
    if (t == _ieru4qmx.InspectorRole) {
      return _ieru4qmx.InspectorRole.fromJson(data) as T;
    }
    if (t == _iox8xize.ReportPayload) {
      return _iox8xize.ReportPayload.fromJson(data) as T;
    }
    if (t == _ifqynyy2.SeverityLevel) {
      return _ifqynyy2.SeverityLevel.fromJson(data) as T;
    }
    if (t == _i2fd4g4n.UploadSession) {
      return _i2fd4g4n.UploadSession.fromJson(data) as T;
    }
    if (t == _if1e96m2.Workshop) {
      return _if1e96m2.Workshop.fromJson(data) as T;
    }
    if (t == _i0azyntu.WorkshopContext) {
      return _i0azyntu.WorkshopContext.fromJson(data) as T;
    }
    if (t == _ixzgb16a.WorkshopEvent) {
      return _ixzgb16a.WorkshopEvent.fromJson(data) as T;
    }
    if (t == _ik0pqiw0.WorkshopSummary) {
      return _ik0pqiw0.WorkshopSummary.fromJson(data) as T;
    }
    if (t == _is.getType<_ipbnnhsr.DefectCategory?>()) {
      return (data != null ? _ipbnnhsr.DefectCategory.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ina6hd2e.DefectFinding?>()) {
      return (data != null ? _ina6hd2e.DefectFinding.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iuwlgp2x.Inspection?>()) {
      return (data != null ? _iuwlgp2x.Inspection.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iko96ipm.InspectionDetail?>()) {
      return (data != null ? _iko96ipm.InspectionDetail.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i4cxch9g.InspectionException?>()) {
      return (data != null
              ? _i4cxch9g.InspectionException.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_id93o84h.InspectionModality?>()) {
      return (data != null ? _id93o84h.InspectionModality.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_io7c4zwf.InspectionStatus?>()) {
      return (data != null ? _io7c4zwf.InspectionStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ihuy7w29.InspectorProfile?>()) {
      return (data != null ? _ihuy7w29.InspectorProfile.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ieru4qmx.InspectorRole?>()) {
      return (data != null ? _ieru4qmx.InspectorRole.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iox8xize.ReportPayload?>()) {
      return (data != null ? _iox8xize.ReportPayload.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ifqynyy2.SeverityLevel?>()) {
      return (data != null ? _ifqynyy2.SeverityLevel.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i2fd4g4n.UploadSession?>()) {
      return (data != null ? _i2fd4g4n.UploadSession.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_if1e96m2.Workshop?>()) {
      return (data != null ? _if1e96m2.Workshop.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i0azyntu.WorkshopContext?>()) {
      return (data != null ? _i0azyntu.WorkshopContext.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ixzgb16a.WorkshopEvent?>()) {
      return (data != null ? _ixzgb16a.WorkshopEvent.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ik0pqiw0.WorkshopSummary?>()) {
      return (data != null ? _ik0pqiw0.WorkshopSummary.fromJson(data) : null)
          as T;
    }
    if (t == List<_ina6hd2e.DefectFinding>) {
      return (data as List)
              .map((e) => deserialize<_ina6hd2e.DefectFinding>(e))
              .toList()
          as T;
    }
    if (t == List<_ihuy7w29.InspectorProfile>) {
      return (data as List)
              .map((e) => deserialize<_ihuy7w29.InspectorProfile>(e))
              .toList()
          as T;
    }
    if (t == Map<String, int>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<int>(v)),
          )
          as T;
    }
    if (t == List<_iko96ipm.InspectionDetail>) {
      return (data as List)
              .map((e) => deserialize<_iko96ipm.InspectionDetail>(e))
              .toList()
          as T;
    }
    if (t == List<_idoz93u2.InspectionDetail>) {
      return (data as List)
              .map((e) => deserialize<_idoz93u2.InspectionDetail>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ipbnnhsr.DefectCategory => 'DefectCategory',
      _ina6hd2e.DefectFinding => 'DefectFinding',
      _izw8z7ou.Greeting => 'Greeting',
      _iuwlgp2x.Inspection => 'Inspection',
      _iko96ipm.InspectionDetail => 'InspectionDetail',
      _i4cxch9g.InspectionException => 'InspectionException',
      _id93o84h.InspectionModality => 'InspectionModality',
      _io7c4zwf.InspectionStatus => 'InspectionStatus',
      _ihuy7w29.InspectorProfile => 'InspectorProfile',
      _ieru4qmx.InspectorRole => 'InspectorRole',
      _iox8xize.ReportPayload => 'ReportPayload',
      _ifqynyy2.SeverityLevel => 'SeverityLevel',
      _i2fd4g4n.UploadSession => 'UploadSession',
      _if1e96m2.Workshop => 'Workshop',
      _i0azyntu.WorkshopContext => 'WorkshopContext',
      _ixzgb16a.WorkshopEvent => 'WorkshopEvent',
      _ik0pqiw0.WorkshopSummary => 'WorkshopSummary',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('cu_conquist.', '');
    }

    switch (data) {
      case _ipbnnhsr.DefectCategory():
        return 'DefectCategory';
      case _ina6hd2e.DefectFinding():
        return 'DefectFinding';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _iuwlgp2x.Inspection():
        return 'Inspection';
      case _iko96ipm.InspectionDetail():
        return 'InspectionDetail';
      case _i4cxch9g.InspectionException():
        return 'InspectionException';
      case _id93o84h.InspectionModality():
        return 'InspectionModality';
      case _io7c4zwf.InspectionStatus():
        return 'InspectionStatus';
      case _ihuy7w29.InspectorProfile():
        return 'InspectorProfile';
      case _ieru4qmx.InspectorRole():
        return 'InspectorRole';
      case _iox8xize.ReportPayload():
        return 'ReportPayload';
      case _ifqynyy2.SeverityLevel():
        return 'SeverityLevel';
      case _i2fd4g4n.UploadSession():
        return 'UploadSession';
      case _if1e96m2.Workshop():
        return 'Workshop';
      case _i0azyntu.WorkshopContext():
        return 'WorkshopContext';
      case _ixzgb16a.WorkshopEvent():
        return 'WorkshopEvent';
      case _ik0pqiw0.WorkshopSummary():
        return 'WorkshopSummary';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'DefectCategory') {
      return deserialize<_ipbnnhsr.DefectCategory>(data['data']);
    }
    if (dataClassName == 'DefectFinding') {
      return deserialize<_ina6hd2e.DefectFinding>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'Inspection') {
      return deserialize<_iuwlgp2x.Inspection>(data['data']);
    }
    if (dataClassName == 'InspectionDetail') {
      return deserialize<_iko96ipm.InspectionDetail>(data['data']);
    }
    if (dataClassName == 'InspectionException') {
      return deserialize<_i4cxch9g.InspectionException>(data['data']);
    }
    if (dataClassName == 'InspectionModality') {
      return deserialize<_id93o84h.InspectionModality>(data['data']);
    }
    if (dataClassName == 'InspectionStatus') {
      return deserialize<_io7c4zwf.InspectionStatus>(data['data']);
    }
    if (dataClassName == 'InspectorProfile') {
      return deserialize<_ihuy7w29.InspectorProfile>(data['data']);
    }
    if (dataClassName == 'InspectorRole') {
      return deserialize<_ieru4qmx.InspectorRole>(data['data']);
    }
    if (dataClassName == 'ReportPayload') {
      return deserialize<_iox8xize.ReportPayload>(data['data']);
    }
    if (dataClassName == 'SeverityLevel') {
      return deserialize<_ifqynyy2.SeverityLevel>(data['data']);
    }
    if (dataClassName == 'UploadSession') {
      return deserialize<_i2fd4g4n.UploadSession>(data['data']);
    }
    if (dataClassName == 'Workshop') {
      return deserialize<_if1e96m2.Workshop>(data['data']);
    }
    if (dataClassName == 'WorkshopContext') {
      return deserialize<_i0azyntu.WorkshopContext>(data['data']);
    }
    if (dataClassName == 'WorkshopEvent') {
      return deserialize<_ixzgb16a.WorkshopEvent>(data['data']);
    }
    if (dataClassName == 'WorkshopSummary') {
      return deserialize<_ik0pqiw0.WorkshopSummary>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('cu_conquist', this);
    _iacs.Protocol().registerHostProtocol('cu_conquist', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ina6hd2e.DefectFinding:
        return _ina6hd2e.DefectFinding.t;
      case _iuwlgp2x.Inspection:
        return _iuwlgp2x.Inspection.t;
      case _ihuy7w29.InspectorProfile:
        return _ihuy7w29.InspectorProfile.t;
      case _if1e96m2.Workshop:
        return _if1e96m2.Workshop.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'cu_conquist';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
