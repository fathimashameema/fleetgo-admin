abstract class FirestoreRepo {
  Future<void> adminLogin(String email, String password);
  Future<void> adminLogout();
  Future<bool> getAdminStatus();
}
