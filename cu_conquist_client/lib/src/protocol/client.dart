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
import 'package:cu_conquist_client/src/protocol/defect_category.dart'
    as _ilzkpj7x;
import 'package:cu_conquist_client/src/protocol/defect_finding.dart'
    as _iirw9v2z;
import 'package:cu_conquist_client/src/protocol/greetings/greeting.dart'
    as _iak37iy6;
import 'package:cu_conquist_client/src/protocol/inspection_detail.dart'
    as _ibo9nyat;
import 'package:cu_conquist_client/src/protocol/inspection_status.dart'
    as _ing8p8wx;
import 'package:cu_conquist_client/src/protocol/report_payload.dart'
    as _iu1titrd;
import 'package:cu_conquist_client/src/protocol/severity_level.dart'
    as _iw22wl1u;
import 'package:cu_conquist_client/src/protocol/upload_session.dart'
    as _i0q17w3r;
import 'package:cu_conquist_client/src/protocol/workshop_context.dart'
    as _ifkmlfc4;
import 'package:cu_conquist_client/src/protocol/workshop_event.dart'
    as _ifxrk8yi;
import 'package:cu_conquist_client/src/protocol/workshop_summary.dart'
    as _i6yqplun;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// Manages human-in-the-loop defect bounding boxes on an inspection.
/// {@category Endpoint}
class EndpointDefect extends _isc.EndpointRef {
  EndpointDefect(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'defect';

  /// Adds a manual defect bounding box drawn/tapped by the inspector.
  _ida.Future<_iirw9v2z.DefectFinding> addManualFinding(
    int inspectionId,
    _ilzkpj7x.DefectCategory category,
    _iw22wl1u.SeverityLevel severity,
    double boxX,
    double boxY,
    double boxWidth,
    double boxHeight, {
    String? note,
  }) => caller.callServerEndpoint<_iirw9v2z.DefectFinding>(
    'defect',
    'addManualFinding',
    {
      'inspectionId': inspectionId,
      'category': category,
      'severity': severity,
      'boxX': boxX,
      'boxY': boxY,
      'boxWidth': boxWidth,
      'boxHeight': boxHeight,
      'note': note,
    },
  );

  /// Confirms or edits an existing AI or manual defect finding.
  _ida.Future<_iirw9v2z.DefectFinding> updateFinding(
    int findingId, {
    bool? confirmed,
    _ilzkpj7x.DefectCategory? category,
    _iw22wl1u.SeverityLevel? severity,
    String? note,
  }) => caller.callServerEndpoint<_iirw9v2z.DefectFinding>(
    'defect',
    'updateFinding',
    {
      'findingId': findingId,
      'confirmed': confirmed,
      'category': category,
      'severity': severity,
      'note': note,
    },
  );

  /// Removes a defect finding (e.g., rejecting a false positive from the model).
  _ida.Future<void> deleteFinding(int findingId) =>
      caller.callServerEndpoint<void>(
        'defect',
        'deleteFinding',
        {'findingId': findingId},
      );
}

/// Handles private weld image uploads, screening, and workshop ledger queries.
/// {@category Endpoint}
class EndpointInspection extends _isc.EndpointRef {
  EndpointInspection(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'inspection';

  /// Streams live inspection change events for the caller's workshop.
  _ida.Stream<_ifxrk8yi.WorkshopEvent> watchWorkshopUpdates() =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_ifxrk8yi.WorkshopEvent>,
        _ifxrk8yi.WorkshopEvent
      >(
        'inspection',
        'watchWorkshopUpdates',
        {},
        {},
      );

  /// Step 1 of signed upload: creates an [Inspection] row and returns a
  /// server-derived private storage upload description.
  _ida.Future<_i0q17w3r.UploadSession> createUploadSession(
    String weldTag, {
    String? material,
    double? tiltDegrees,
    double? stabilityScore,
    double? lightingScore,
  }) => caller.callServerEndpoint<_i0q17w3r.UploadSession>(
    'inspection',
    'createUploadSession',
    {
      'weldTag': weldTag,
      'material': material,
      'tiltDegrees': tiltDegrees,
      'stabilityScore': stabilityScore,
      'lightingScore': lightingScore,
    },
  );

  /// Step 2 of signed upload: verifies storage bytes, runs [DefectAnalyzer],
  /// persists findings, and returns the hydrated [InspectionDetail].
  _ida.Future<_ibo9nyat.InspectionDetail> completeUploadAndAnalyze(
    int inspectionId,
    int imageWidth,
    int imageHeight,
  ) => caller.callServerEndpoint<_ibo9nyat.InspectionDetail>(
    'inspection',
    'completeUploadAndAnalyze',
    {
      'inspectionId': inspectionId,
      'imageWidth': imageWidth,
      'imageHeight': imageHeight,
    },
  );

  /// Lists inspections belonging to the caller's workshop, newest first.
  _ida.Future<List<_ibo9nyat.InspectionDetail>> listInspections({
    _ing8p8wx.InspectionStatus? statusFilter,
    required int limit,
    required int offset,
  }) => caller.callServerEndpoint<List<_ibo9nyat.InspectionDetail>>(
    'inspection',
    'listInspections',
    {
      'statusFilter': statusFilter,
      'limit': limit,
      'offset': offset,
    },
  );

  /// Returns full inspection detail and a fresh signed image URL.
  _ida.Future<_ibo9nyat.InspectionDetail> getInspectionDetail(
    int inspectionId,
  ) => caller.callServerEndpoint<_ibo9nyat.InspectionDetail>(
    'inspection',
    'getInspectionDetail',
    {'inspectionId': inspectionId},
  );

  /// Records the inspector's Pass / Needs Review / Fail decision.
  _ida.Future<_ibo9nyat.InspectionDetail> reviewInspection(
    int inspectionId,
    _ing8p8wx.InspectionStatus status,
    _iw22wl1u.SeverityLevel overallSeverity, {
    String? notes,
  }) => caller.callServerEndpoint<_ibo9nyat.InspectionDetail>(
    'inspection',
    'reviewInspection',
    {
      'inspectionId': inspectionId,
      'status': status,
      'overallSeverity': overallSeverity,
      'notes': notes,
    },
  );

  /// Deletes an inspection (creator or workshop lead only).
  _ida.Future<void> deleteInspection(int inspectionId) =>
      caller.callServerEndpoint<void>(
        'inspection',
        'deleteInspection',
        {'inspectionId': inspectionId},
      );
}

/// Computes workshop quality metrics and structured shareable reports.
/// {@category Endpoint}
class EndpointReport extends _isc.EndpointRef {
  EndpointReport(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'report';

  /// Returns aggregated quality-control statistics for the caller's workshop.
  _ida.Future<_i6yqplun.WorkshopSummary> getWorkshopSummary() =>
      caller.callServerEndpoint<_i6yqplun.WorkshopSummary>(
        'report',
        'getWorkshopSummary',
        {},
      );

  /// Generates a clean plain-text inspection report for sharing or archiving.
  _ida.Future<_iu1titrd.ReportPayload> getReportPayload(int inspectionId) =>
      caller.callServerEndpoint<_iu1titrd.ReportPayload>(
        'report',
        'getReportPayload',
        {'inspectionId': inspectionId},
      );
}

/// Manages workshop workspaces and inspector profiles.
/// {@category Endpoint}
class EndpointWorkshop extends _isc.EndpointRef {
  EndpointWorkshop(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'workshop';

  /// Returns the signed-in inspector's workshop context, or `null` if they
  /// have not created or joined a workshop yet.
  _ida.Future<_ifkmlfc4.WorkshopContext?> getMyWorkspace() =>
      caller.callServerEndpoint<_ifkmlfc4.WorkshopContext?>(
        'workshop',
        'getMyWorkspace',
        {},
      );

  /// Creates a new workshop and assigns the caller as its lead inspector.
  _ida.Future<_ifkmlfc4.WorkshopContext> createWorkshop(
    String workshopName,
    String displayName,
  ) => caller.callServerEndpoint<_ifkmlfc4.WorkshopContext>(
    'workshop',
    'createWorkshop',
    {
      'workshopName': workshopName,
      'displayName': displayName,
    },
  );

  /// Joins an existing workshop using its 6-character join code.
  _ida.Future<_ifkmlfc4.WorkshopContext> joinWorkshop(
    String joinCode,
    String displayName,
  ) => caller.callServerEndpoint<_ifkmlfc4.WorkshopContext>(
    'workshop',
    'joinWorkshop',
    {
      'joinCode': joinCode,
      'displayName': displayName,
    },
  );

  /// Updates the signed-in inspector's display name.
  _ida.Future<_ifkmlfc4.WorkshopContext> updateDisplayName(
    String displayName,
  ) => caller.callServerEndpoint<_ifkmlfc4.WorkshopContext>(
    'workshop',
    'updateDisplayName',
    {'displayName': displayName},
  );

  /// Detaches the signed-in inspector from their current workshop so they
  /// can create or join another workshop while preserving past inspections.
  _ida.Future<void> leaveWorkshop() => caller.callServerEndpoint<void>(
    'workshop',
    'leaveWorkshop',
    {},
  );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_iak37iy6.Greeting> hello(String name) =>
      caller.callServerEndpoint<_iak37iy6.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointDefect defect = EndpointDefect(this);

  late final EndpointInspection inspection = EndpointInspection(this);

  late final EndpointReport report = EndpointReport(this);

  late final EndpointWorkshop workshop = EndpointWorkshop(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'defect': defect,
    'inspection': inspection,
    'report': report,
    'workshop': workshop,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
