import 'dart:convert';

import 'package:kc_app/models/base.dart';

class Customer extends BaseModel {
  final String firstName;
  final String middleName;
  final String lastName;
  final String contactNumber;
  final String address;
  final String? createDate;
  final String? updateDate;

  Customer({
    int? id,
    required this.firstName,
    required this.middleName,
    required this.lastName,
    required this.contactNumber,
    required this.address,
    this.createDate,
    this.updateDate,
  }) {
    this.id = id;
  }

  Customer copyWith({
    int? id,
    String? firstName,
    String? middleName,
    String? lastName,
    String? contactNumber,
    String? address,
  }) {
    return Customer(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      middleName: middleName ?? this.middleName,
      lastName: lastName ?? this.lastName,
      contactNumber: contactNumber ?? this.contactNumber,
      address: address ?? this.address,
    );
  }

  @override
  Map<String, dynamic> toMap() => {
    'id': id,
    'first_name': firstName,
    'middle_name': middleName,
    'last_name': lastName,
    'contact_number': contactNumber,
    'address': address,
    'create_date': createDate,
    'update_date': updateDate,
  };

  factory Customer.fromMap(Map<String, dynamic> json) {
    return Customer(
      id: json['id']?.toInt() ?? 0,
      firstName: json['first_name'] ?? '',
      middleName: json['middle_name'] ?? '',
      lastName: json['last_name'] ?? '',
      contactNumber: json['contact_number'] ?? '',
      address: json['address'] ?? '',
      createDate: json['create_date'] ?? '',
      updateDate: json['update_date'] ?? '',
    );
  }

  String toJson() => json.encode(toMap());

  factory Customer.fromJson(String source) =>
      Customer.fromMap(json.decode(source));

  @override
  String toString() =>
      'Customer(id: $id, firstName: $firstName, middleName: $middleName, lastName: $lastName, contactNumber: $contactNumber, address: $address, createDate: $createDate, updateDate: $updateDate)';
}
