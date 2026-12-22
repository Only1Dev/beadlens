import 'package:cu_conquist_client/cu_conquist_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../client.dart';

/// Emits `true` when authenticated and `false` when signed out.
final authStateProvider = StreamProvider<bool>((ref) async* {
  yield client.auth.isAuthenticated;

  // Bridge ValueListenable<AuthSuccess?> into a Dart stream.
  var current = client.auth.isAuthenticated;
  final stream = Stream<bool>.multi((controller) {
    void listener() {
      final next = client.auth.isAuthenticated;
      if (next != current) {
        current = next;
        controller.add(next);
      }
    }

    client.auth.authInfoListenable.addListener(listener);
    controller.onCancel = () {
      client.auth.authInfoListenable.removeListener(listener);
    };
  });

  yield* stream;
});

/// Holds the signed-in inspector's [WorkshopContext], or `null` when
/// authenticated but not yet assigned to a workshop.
final workshopProvider =
    AsyncNotifierProvider<WorkshopNotifier, WorkshopContext?>(
      WorkshopNotifier.new,
    );

class WorkshopNotifier extends AsyncNotifier<WorkshopContext?> {
  @override
  Future<WorkshopContext?> build() async {
    final isSignedIn = ref.watch(authStateProvider).value ?? false;
    if (!isSignedIn) {
      return null;
    }
    return client.workshop.getMyWorkspace();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => client.workshop.getMyWorkspace());
  }

  Future<void> createWorkshop({
    required String workshopName,
    required String displayName,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => client.workshop.createWorkshop(workshopName, displayName),
    );
  }

  Future<void> joinWorkshop({
    required String joinCode,
    required String displayName,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => client.workshop.joinWorkshop(joinCode, displayName),
    );
  }

  Future<void> updateDisplayName(String displayName) async {
    final previous = state.value;
    state = const AsyncLoading();
    try {
      final updated = await client.workshop.updateDisplayName(displayName);
      state = AsyncData(updated);
    } catch (err, st) {
      if (previous != null) {
        state = AsyncData(previous);
      } else {
        state = AsyncError(err, st);
      }
      rethrow;
    }
  }

  Future<void> leaveWorkshop() async {
    state = const AsyncLoading();
    try {
      await client.workshop.leaveWorkshop();
      state = const AsyncData(null);
    } catch (err, st) {
      state = AsyncError(err, st);
      rethrow;
    }
  }

  Future<void> signOut() async {
    await client.auth.signOutDevice();
    state = const AsyncData(null);
  }
}
