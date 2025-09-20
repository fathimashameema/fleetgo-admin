import 'package:admin_repository/admin_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAdminRepository implements AdminRepo {
  FirebaseAdminRepository({
    FirebaseAuth? firebaseAuth,
  }) : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance;
  final FirebaseAuth _firebaseAuth;
  String storedVerificationId = '';
  FirestoreRepo firestoreRepo = FirestoreAdminRepository();

  @override
  Stream<User?> get userStatus {
    return _firebaseAuth.authStateChanges().map((firebaseUser) {
      final user = firebaseUser;
      return user;
    });
  }
}
