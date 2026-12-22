import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

/// Shared server-side authorization helpers for BeadLens endpoints.
Future<UuidValue> requireAuthUserId(Session session) async {
  final authUserId = session.authenticated?.authUserId;
  if (authUserId == null) {
    throw InspectionException(
      message: 'Authentication required. Please sign in to continue.',
      code: 'unauthenticated',
    );
  }
  return authUserId;
}

/// Fetches the signed-in inspector's profile or throws if they have not
/// joined or created a workshop yet.
Future<InspectorProfile> requireInspectorProfile(Session session) async {
  final authUserId = await requireAuthUserId(session);
  final profile = await InspectorProfile.db.findFirstRow(
    session,
    where: (t) => t.authUserId.equals(authUserId),
  );
  if (profile == null || profile.workshopId == null) {
    throw InspectionException(
      message: 'Join or create a workshop before performing inspections.',
      code: 'no_workshop',
    );
  }
  return profile;
}
