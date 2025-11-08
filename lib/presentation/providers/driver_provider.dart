import 'package:admin_repository/admin_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final driverRepositoryProvider = Provider<FirestoreRepo>((ref) {
  return FirestoreAdminRepository();
});

final activeDriversProvider = StreamProvider<List<DriverModel>>((ref) {
  final repo = ref.watch(driverRepositoryProvider);
  return repo.getDriverData(); 
});

final requestedDriversProvider = StreamProvider<List<DriverModel>>((ref) {
  final repo = ref.watch(driverRepositoryProvider);
  return repo.getDriverRequests();
});

final requestedDriversNum = StreamProvider<int>((ref) async* {
  final repo = ref.watch(driverRepositoryProvider);

  await for (final requests in repo.getDriverRequests()) { 
    yield requests.length;
  }
});

final approveDriverProvider = FutureProvider.family<void, String>((
  ref,
  driverId,
) async {
  final repo = ref.watch(driverRepositoryProvider);
  return repo.approveDriver(driverId);
});
final rejectDriverProvider = FutureProvider.family<void, String>((
  ref,
  driverId,
) async {
  final repo = ref.watch(driverRepositoryProvider);
  return repo.rejectDriver(driverId);
});
