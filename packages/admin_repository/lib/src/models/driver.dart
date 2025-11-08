import 'package:equatable/equatable.dart';

class DriverModel extends Equatable {
  final String id;
  final String name;
  final String email;
  final String experience;
  final String role;
  final String requestStatus;
  final bool isProfileComplete;
  final String vehicleType;
  final String? profile;
  final String? licence;
  final String? insurance;
  final String? permit;
  final String? rc;
  final String? pvc;
  final String? addressProof;

  const DriverModel({
    required this.id,
    required this.name,
    required this.email,
    required this.experience,
    required this.role,
    required this.requestStatus,
    required this.isProfileComplete,
    required this.vehicleType,
    this.profile,
    this.licence,
    this.insurance,
    this.permit,
    this.rc,
    this.pvc,
    this.addressProof,
  });

  factory DriverModel.fromFirestore(Map<String, dynamic> data, String id) {
    return DriverModel(
      id: id,
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      experience: data['experience'] ?? '',
      role: data['role'] ?? '',
      requestStatus: data['requestStatus'] ?? '',
      isProfileComplete: data['isProfileComplete'] ?? false,
      vehicleType: data['vehicleType'] ?? '',
      profile: data['profile'],
      licence: data['licence'],
      insurance: data['insurance'],
      permit: data['permit'],
      rc: data['rc'],
      pvc: data['pvc'],
      addressProof: data['addressProof'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "name": name,
      "email": email,
      "experience": experience,
      "role": role,
      "requestStatus": requestStatus,
      "isProfileComplete": isProfileComplete,
      "vehicleType": vehicleType,
      "profile": profile,
      "licence": licence,
      "insurance": insurance,
      "permit": permit,
      "rc": rc,
      "pvc": pvc,
      "addressProof": addressProof,
    };
  }

  @override
  List<Object?> get props => throw UnimplementedError();
}
