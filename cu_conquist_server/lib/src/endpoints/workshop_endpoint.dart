import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_helper.dart';

/// Manages workshop workspaces and inspector profiles.
class WorkshopEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  static const _codeAlphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
  static final _random = Random.secure();

  /// Returns the signed-in inspector's workshop context, or `null` if they
  /// have not created or joined a workshop yet.
  Future<WorkshopContext?> getMyWorkspace(Session session) async {
    final authUserId = await requireAuthUserId(session);
    final profile = await InspectorProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (profile == null || profile.workshopId == null) {
      return null;
    }
    return _buildContext(session, profile);
  }

  /// Creates a new workshop and assigns the caller as its lead inspector.
  Future<WorkshopContext> createWorkshop(
    Session session,
    String workshopName,
    String displayName,
  ) async {
    final authUserId = await requireAuthUserId(session);
    final cleanWorkshop = workshopName.trim();
    final cleanName = displayName.trim();

    if (cleanWorkshop.length < 2 || cleanWorkshop.length > 60) {
      throw InspectionException(
        message: 'Workshop name must be between 2 and 60 characters.',
        code: 'invalid_workshop_name',
      );
    }
    if (cleanName.length < 2 || cleanName.length > 40) {
      throw InspectionException(
        message: 'Inspector name must be between 2 and 40 characters.',
        code: 'invalid_display_name',
      );
    }

    final existing = await InspectorProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (existing != null && existing.workshopId != null) {
      throw InspectionException(
        message: 'You already belong to a workshop.',
        code: 'already_in_workshop',
      );
    }

    final joinCode = await _generateUniqueJoinCode(session);
    final workshop = await Workshop.db.insertRow(
      session,
      Workshop(
        name: cleanWorkshop,
        joinCode: joinCode,
        createdByAuthUserId: authUserId,
      ),
    );

    final profile = existing == null
        ? await InspectorProfile.db.insertRow(
            session,
            InspectorProfile(
              authUserId: authUserId,
              workshopId: workshop.id!,
              displayName: cleanName,
              role: InspectorRole.lead,
            ),
          )
        : await InspectorProfile.db.updateRow(
            session,
            existing.copyWith(
              workshopId: workshop.id!,
              displayName: cleanName,
              role: InspectorRole.lead,
            ),
          );

    return _buildContext(session, profile);
  }

  /// Joins an existing workshop using its 6-character join code.
  Future<WorkshopContext> joinWorkshop(
    Session session,
    String joinCode,
    String displayName,
  ) async {
    final authUserId = await requireAuthUserId(session);
    final cleanCode = joinCode.trim().toUpperCase();
    final cleanName = displayName.trim();

    if (cleanCode.length < 4) {
      throw InspectionException(
        message: 'Enter a valid workshop join code.',
        code: 'invalid_join_code',
      );
    }
    if (cleanName.length < 2 || cleanName.length > 40) {
      throw InspectionException(
        message: 'Inspector name must be between 2 and 40 characters.',
        code: 'invalid_display_name',
      );
    }

    final existing = await InspectorProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (existing != null && existing.workshopId != null) {
      throw InspectionException(
        message: 'You already belong to a workshop.',
        code: 'already_in_workshop',
      );
    }

    final workshop = await Workshop.db.findFirstRow(
      session,
      where: (t) => t.joinCode.equals(cleanCode),
    );
    if (workshop == null) {
      throw InspectionException(
        message: 'No workshop found with code "$cleanCode".',
        code: 'workshop_not_found',
      );
    }

    final profile = existing == null
        ? await InspectorProfile.db.insertRow(
            session,
            InspectorProfile(
              authUserId: authUserId,
              workshopId: workshop.id!,
              displayName: cleanName,
              role: InspectorRole.inspector,
            ),
          )
        : await InspectorProfile.db.updateRow(
            session,
            existing.copyWith(
              workshopId: workshop.id!,
              displayName: cleanName,
              role: InspectorRole.inspector,
            ),
          );

    return _buildContext(session, profile);
  }

  /// Updates the signed-in inspector's display name.
  Future<WorkshopContext> updateDisplayName(
    Session session,
    String displayName,
  ) async {
    final profile = await requireInspectorProfile(session);
    final cleanName = displayName.trim();
    if (cleanName.length < 2 || cleanName.length > 40) {
      throw InspectionException(
        message: 'Inspector name must be between 2 and 40 characters.',
        code: 'invalid_display_name',
      );
    }
    final updated = await InspectorProfile.db.updateRow(
      session,
      profile.copyWith(displayName: cleanName),
    );
    return _buildContext(session, updated);
  }

  /// Detaches the signed-in inspector from their current workshop so they
  /// can create or join another workshop while preserving past inspections.
  Future<void> leaveWorkshop(Session session) async {
    final profile = await requireInspectorProfile(session);
    await InspectorProfile.db.updateRow(
      session,
      profile.copyWith(
        workshopId: null,
        role: InspectorRole.inspector,
      ),
    );
  }

  Future<WorkshopContext> _buildContext(
    Session session,
    InspectorProfile profile,
  ) async {
    final workshopId = profile.workshopId!;
    final workshop = await Workshop.db.findById(session, workshopId);
    if (workshop == null) {
      throw InspectionException(
        message: 'Assigned workshop could not be found.',
        code: 'workshop_not_found',
      );
    }
    final members = await InspectorProfile.db.find(
      session,
      where: (t) => t.workshopId.equals(workshopId),
      orderBy: (t) => t.createdAt,
    );
    return WorkshopContext(
      profile: profile,
      workshop: workshop,
      members: members,
    );
  }

  Future<String> _generateUniqueJoinCode(Session session) async {
    for (var attempt = 0; attempt < 10; attempt++) {
      final code = List.generate(
        6,
        (_) => _codeAlphabet[_random.nextInt(_codeAlphabet.length)],
      ).join();
      final taken = await Workshop.db.findFirstRow(
        session,
        where: (t) => t.joinCode.equals(code),
      );
      if (taken == null) return code;
    }
    throw InspectionException(
      message: 'Could not generate a unique workshop code. Please try again.',
      code: 'code_generation_failed',
    );
  }
}
