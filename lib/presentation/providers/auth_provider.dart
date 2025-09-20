import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:admin_repository/admin_repository.dart';

final firestoreRepoProvider = Provider<FirestoreRepo>(
  (ref) => FirestoreAdminRepository(),
);

final authCheckProvider = FutureProvider<bool>((ref) async {
  final repo = ref.read(firestoreRepoProvider);
  return await repo.getAdminStatus();
});

final authLoginProvider = Provider((ref) => FirestoreAdminRepository());
