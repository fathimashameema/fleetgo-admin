import 'package:firebase_auth/firebase_auth.dart';

abstract class AdminRepo {
  Stream<User?> get userStatus;
  
}
