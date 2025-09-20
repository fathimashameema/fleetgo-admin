import 'dart:developer';

import 'package:admin_repository/admin_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreAdminRepository extends FirestoreRepo {
  FirestoreAdminRepository({
    FirebaseFirestore? firestoreInstance,
  }) : _firestoreInstance = firestoreInstance ?? FirebaseFirestore.instance;
  final FirebaseFirestore _firestoreInstance;
  final userCollection = FirebaseFirestore.instance.collection('admin');

  @override
  Future<void> adminLogin(String email, String password) async {
    try {
      await userCollection
          .doc('adminData')
          .set({'email': email, 'password': password, 'isLoggedIn': true});
    } catch (e) {
      log(e.toString());
      rethrow;
    }
  }

  @override
  Future<void> adminLogout() async {
    try {
      await userCollection
          .doc('adminData')
          .set({'isLoggedIn': false}, SetOptions(merge: true));
    } catch (e) {
      log(e.toString());
      rethrow;
    }
  }

  @override
  Future<bool> getAdminStatus() async {
    try {
      final data = await userCollection.doc('adminData').get();
      log(data['isLoggedIn'].toString());
      return data['isLoggedIn'];
    } catch (e) {
      log(e.toString());
      rethrow;
    }
  }
}
