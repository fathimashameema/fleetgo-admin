import 'dart:developer';

import 'package:admin_repository/admin_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreAdminRepository extends FirestoreRepo {
  FirestoreAdminRepository({
    FirebaseFirestore? firestoreInstance,
  }) : _firestoreInstance = firestoreInstance ?? FirebaseFirestore.instance;
  final FirebaseFirestore _firestoreInstance;
  final userCollection = FirebaseFirestore.instance.collection('admin');
  final driverCollection = FirebaseFirestore.instance.collection('driver');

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

  @override
  Stream<List<DriverModel>> getDriverData() {
    return driverCollection
        .where('role', isEqualTo: 'Driver')
        .where('requestStatus', isEqualTo: 'approved')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => DriverModel.fromFirestore(doc.data(), doc.id))
            .toList());
  }

  @override
  Stream<List<DriverModel>> getDriverRequests() {
    return driverCollection
        .where('role', isEqualTo: 'Driver')
        .where('requestStatus', isEqualTo: 'send')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => DriverModel.fromFirestore(doc.data(), doc.id))
            .toList());
  }

  @override
  Future<void> approveDriver(String driverId) async {
    try {
      await driverCollection.doc(driverId).update({
        "requestStatus": "approved",
      });
    } catch (e) {
      log(e.toString());
    }
  }

  @override
  Future<void> rejectDriver(String driverId) async {
    try {
      await driverCollection.doc(driverId).update({
        "requestStatus": "rejected",
      });
    } catch (e) {
      log(e.toString());
    }
  }
}
