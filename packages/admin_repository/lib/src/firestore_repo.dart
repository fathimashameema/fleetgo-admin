import 'package:admin_repository/admin_repository.dart';

abstract class FirestoreRepo {
  Future<void> adminLogin(String email, String password);
  Future<void> adminLogout();
  Future<bool> getAdminStatus();
  Stream<List<DriverModel>> getDriverData();
  Stream<List<DriverModel>> getDriverRequests();
  Future<void> approveDriver(String driverId);
  Future<void> rejectDriver(String driverId);

}
