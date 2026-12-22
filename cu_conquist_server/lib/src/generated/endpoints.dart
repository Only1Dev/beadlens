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
import 'package:cu_conquist_server/src/generated/defect_category.dart'
    as _ikx4c8dy;
import 'package:cu_conquist_server/src/generated/inspection_status.dart'
    as _ioq5d1jq;
import 'package:cu_conquist_server/src/generated/severity_level.dart'
    as _i386ijqn;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../endpoints/defect_endpoint.dart' as _iqhgw4vu;
import '../endpoints/inspection_endpoint.dart' as _iezvkxu9;
import '../endpoints/report_endpoint.dart' as _i90z2r7i;
import '../endpoints/workshop_endpoint.dart' as _iwlbugt6;
import '../greetings/greeting_endpoint.dart' as _il624ik7;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'defect': _iqhgw4vu.DefectEndpoint()
        ..initialize(
          server,
          'defect',
          null,
        ),
      'inspection': _iezvkxu9.InspectionEndpoint()
        ..initialize(
          server,
          'inspection',
          null,
        ),
      'report': _i90z2r7i.ReportEndpoint()
        ..initialize(
          server,
          'report',
          null,
        ),
      'workshop': _iwlbugt6.WorkshopEndpoint()
        ..initialize(
          server,
          'workshop',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['defect'] = _is.EndpointConnector(
      name: 'defect',
      endpoint: endpoints['defect']!,
      methodConnectors: {
        'addManualFinding': _is.MethodConnector(
          name: 'addManualFinding',
          params: {
            'inspectionId': _is.ParameterDescription(
              name: 'inspectionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<_ikx4c8dy.DefectCategory>(),
              nullable: false,
            ),
            'severity': _is.ParameterDescription(
              name: 'severity',
              type: _is.getType<_i386ijqn.SeverityLevel>(),
              nullable: false,
            ),
            'boxX': _is.ParameterDescription(
              name: 'boxX',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'boxY': _is.ParameterDescription(
              name: 'boxY',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'boxWidth': _is.ParameterDescription(
              name: 'boxWidth',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'boxHeight': _is.ParameterDescription(
              name: 'boxHeight',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'note': _is.ParameterDescription(
              name: 'note',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['defect'] as _iqhgw4vu.DefectEndpoint)
                  .addManualFinding(
                    session,
                    params['inspectionId'],
                    params['category'],
                    params['severity'],
                    params['boxX'],
                    params['boxY'],
                    params['boxWidth'],
                    params['boxHeight'],
                    note: params['note'],
                  ),
        ),
        'updateFinding': _is.MethodConnector(
          name: 'updateFinding',
          params: {
            'findingId': _is.ParameterDescription(
              name: 'findingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'confirmed': _is.ParameterDescription(
              name: 'confirmed',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<_ikx4c8dy.DefectCategory?>(),
              nullable: true,
            ),
            'severity': _is.ParameterDescription(
              name: 'severity',
              type: _is.getType<_i386ijqn.SeverityLevel?>(),
              nullable: true,
            ),
            'note': _is.ParameterDescription(
              name: 'note',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['defect'] as _iqhgw4vu.DefectEndpoint)
                  .updateFinding(
                    session,
                    params['findingId'],
                    confirmed: params['confirmed'],
                    category: params['category'],
                    severity: params['severity'],
                    note: params['note'],
                  ),
        ),
        'deleteFinding': _is.MethodConnector(
          name: 'deleteFinding',
          params: {
            'findingId': _is.ParameterDescription(
              name: 'findingId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['defect'] as _iqhgw4vu.DefectEndpoint)
                  .deleteFinding(
                    session,
                    params['findingId'],
                  ),
        ),
      },
    );
    connectors['inspection'] = _is.EndpointConnector(
      name: 'inspection',
      endpoint: endpoints['inspection']!,
      methodConnectors: {
        'createUploadSession': _is.MethodConnector(
          name: 'createUploadSession',
          params: {
            'weldTag': _is.ParameterDescription(
              name: 'weldTag',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'material': _is.ParameterDescription(
              name: 'material',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'tiltDegrees': _is.ParameterDescription(
              name: 'tiltDegrees',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'stabilityScore': _is.ParameterDescription(
              name: 'stabilityScore',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'lightingScore': _is.ParameterDescription(
              name: 'lightingScore',
              type: _is.getType<double?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['inspection'] as _iezvkxu9.InspectionEndpoint)
                      .createUploadSession(
                        session,
                        params['weldTag'],
                        material: params['material'],
                        tiltDegrees: params['tiltDegrees'],
                        stabilityScore: params['stabilityScore'],
                        lightingScore: params['lightingScore'],
                      ),
        ),
        'completeUploadAndAnalyze': _is.MethodConnector(
          name: 'completeUploadAndAnalyze',
          params: {
            'inspectionId': _is.ParameterDescription(
              name: 'inspectionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'imageWidth': _is.ParameterDescription(
              name: 'imageWidth',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'imageHeight': _is.ParameterDescription(
              name: 'imageHeight',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['inspection'] as _iezvkxu9.InspectionEndpoint)
                      .completeUploadAndAnalyze(
                        session,
                        params['inspectionId'],
                        params['imageWidth'],
                        params['imageHeight'],
                      ),
        ),
        'listInspections': _is.MethodConnector(
          name: 'listInspections',
          params: {
            'statusFilter': _is.ParameterDescription(
              name: 'statusFilter',
              type: _is.getType<_ioq5d1jq.InspectionStatus?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['inspection'] as _iezvkxu9.InspectionEndpoint)
                      .listInspections(
                        session,
                        statusFilter: params['statusFilter'],
                        limit: params['limit'],
                        offset: params['offset'],
                      ),
        ),
        'getInspectionDetail': _is.MethodConnector(
          name: 'getInspectionDetail',
          params: {
            'inspectionId': _is.ParameterDescription(
              name: 'inspectionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['inspection'] as _iezvkxu9.InspectionEndpoint)
                      .getInspectionDetail(
                        session,
                        params['inspectionId'],
                      ),
        ),
        'reviewInspection': _is.MethodConnector(
          name: 'reviewInspection',
          params: {
            'inspectionId': _is.ParameterDescription(
              name: 'inspectionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_ioq5d1jq.InspectionStatus>(),
              nullable: false,
            ),
            'overallSeverity': _is.ParameterDescription(
              name: 'overallSeverity',
              type: _is.getType<_i386ijqn.SeverityLevel>(),
              nullable: false,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['inspection'] as _iezvkxu9.InspectionEndpoint)
                      .reviewInspection(
                        session,
                        params['inspectionId'],
                        params['status'],
                        params['overallSeverity'],
                        notes: params['notes'],
                      ),
        ),
        'deleteInspection': _is.MethodConnector(
          name: 'deleteInspection',
          params: {
            'inspectionId': _is.ParameterDescription(
              name: 'inspectionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['inspection'] as _iezvkxu9.InspectionEndpoint)
                      .deleteInspection(
                        session,
                        params['inspectionId'],
                      ),
        ),
        'watchWorkshopUpdates': _is.MethodStreamConnector(
          name: 'watchWorkshopUpdates',
          params: {},
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['inspection'] as _iezvkxu9.InspectionEndpoint)
                  .watchWorkshopUpdates(session),
        ),
      },
    );
    connectors['report'] = _is.EndpointConnector(
      name: 'report',
      endpoint: endpoints['report']!,
      methodConnectors: {
        'getWorkshopSummary': _is.MethodConnector(
          name: 'getWorkshopSummary',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['report'] as _i90z2r7i.ReportEndpoint)
                  .getWorkshopSummary(session),
        ),
        'getReportPayload': _is.MethodConnector(
          name: 'getReportPayload',
          params: {
            'inspectionId': _is.ParameterDescription(
              name: 'inspectionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['report'] as _i90z2r7i.ReportEndpoint)
                  .getReportPayload(
                    session,
                    params['inspectionId'],
                  ),
        ),
      },
    );
    connectors['workshop'] = _is.EndpointConnector(
      name: 'workshop',
      endpoint: endpoints['workshop']!,
      methodConnectors: {
        'getMyWorkspace': _is.MethodConnector(
          name: 'getMyWorkspace',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['workshop'] as _iwlbugt6.WorkshopEndpoint)
                  .getMyWorkspace(session),
        ),
        'createWorkshop': _is.MethodConnector(
          name: 'createWorkshop',
          params: {
            'workshopName': _is.ParameterDescription(
              name: 'workshopName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'displayName': _is.ParameterDescription(
              name: 'displayName',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['workshop'] as _iwlbugt6.WorkshopEndpoint)
                  .createWorkshop(
                    session,
                    params['workshopName'],
                    params['displayName'],
                  ),
        ),
        'joinWorkshop': _is.MethodConnector(
          name: 'joinWorkshop',
          params: {
            'joinCode': _is.ParameterDescription(
              name: 'joinCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'displayName': _is.ParameterDescription(
              name: 'displayName',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['workshop'] as _iwlbugt6.WorkshopEndpoint)
                  .joinWorkshop(
                    session,
                    params['joinCode'],
                    params['displayName'],
                  ),
        ),
        'updateDisplayName': _is.MethodConnector(
          name: 'updateDisplayName',
          params: {
            'displayName': _is.ParameterDescription(
              name: 'displayName',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['workshop'] as _iwlbugt6.WorkshopEndpoint)
                  .updateDisplayName(
                    session,
                    params['displayName'],
                  ),
        ),
        'leaveWorkshop': _is.MethodConnector(
          name: 'leaveWorkshop',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['workshop'] as _iwlbugt6.WorkshopEndpoint)
                  .leaveWorkshop(session),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
  }
}
