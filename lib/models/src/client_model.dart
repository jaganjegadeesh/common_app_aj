import 'dart:convert';
import '/models/models.dart';

class ClientModel {
  final String? uid;
  final String? salutation;
  final String clientName;
  final String email;
  final String password;
  final String mobileNumber;
  final String? gender;
  final String? changeLanguage;
  final String? profilePictureUrl;
  final bool loginAllowed;
  final bool receiveEmailNotifications;
  final String companyName;
  final String? officialWebsite;
  final String? gstVatNumber;
  final String? officePhoneNo;
  final RegionModel? country;
  final StateModel? state;
  final CityModel? city;
  final String? postalCode;
  final String? createdBy;
  final String? companyAddress;
  final String? shippingAddress;
  final String? notes;
  final String? companyLogoUrl;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  ClientModel({
    this.uid,
    this.salutation,
    required this.clientName,
    required this.email,
    required this.password,
    required this.mobileNumber,
    this.gender,
    this.changeLanguage,
    this.profilePictureUrl,
    required this.loginAllowed,
    required this.receiveEmailNotifications,
    required this.companyName,
    this.officialWebsite,
    this.gstVatNumber,
    this.officePhoneNo,
    this.country,
    this.state,
    this.city,
    this.postalCode,
    this.createdBy,
    this.companyAddress,
    this.shippingAddress,
    this.notes,
    this.companyLogoUrl,
    this.isActive = true,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  ClientModel copyWith({
    String? uid,
    String? salutation,
    String? clientName,
    String? email,
    String? password,
    String? mobileNumber,
    String? gender,
    String? changeLanguage,
    String? profilePictureUrl,
    bool? loginAllowed,
    bool? receiveEmailNotifications,
    String? companyName,
    String? officialWebsite,
    String? gstVatNumber,
    String? officePhoneNo,
    RegionModel? country,
    StateModel? state,
    CityModel? city,
    String? postalCode,
    String? createdBy,
    String? companyAddress,
    String? shippingAddress,
    String? notes,
    String? companyLogoUrl,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ClientModel(
      uid: uid ?? this.uid,
      salutation: salutation ?? this.salutation,
      clientName: clientName ?? this.clientName,
      email: email ?? this.email,
      password: password ?? this.password,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      gender: gender ?? this.gender,
      changeLanguage: changeLanguage ?? this.changeLanguage,
      profilePictureUrl: profilePictureUrl ?? this.profilePictureUrl,
      loginAllowed: loginAllowed ?? this.loginAllowed,
      receiveEmailNotifications:
          receiveEmailNotifications ?? this.receiveEmailNotifications,
      companyName: companyName ?? this.companyName,
      officialWebsite: officialWebsite ?? this.officialWebsite,
      gstVatNumber: gstVatNumber ?? this.gstVatNumber,
      officePhoneNo: officePhoneNo ?? this.officePhoneNo,
      country: country ?? this.country,
      state: state ?? this.state,
      city: city ?? this.city,
      postalCode: postalCode ?? this.postalCode,
      createdBy: createdBy ?? this.createdBy,
      companyAddress: companyAddress ?? this.companyAddress,
      shippingAddress: shippingAddress ?? this.shippingAddress,
      notes: notes ?? this.notes,
      companyLogoUrl: companyLogoUrl ?? this.companyLogoUrl,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'salutation': salutation,
      'clientName': clientName,
      'email': email,
      'password': password,
      'mobileNumber': mobileNumber,
      'gender': gender,
      'changeLanguage': changeLanguage,
      'profilePictureUrl': profilePictureUrl,
      'loginAllowed': loginAllowed,
      'receiveEmailNotifications': receiveEmailNotifications,
      'companyName': companyName,
      'officialWebsite': officialWebsite,
      'gstVatNumber': gstVatNumber,
      'officePhoneNo': officePhoneNo,
      'country': country?.toMap(),
      'state': state?.toMap(),
      'city': city?.toMap(),
      'postalCode': postalCode,
      'createdBy': createdBy,
      'companyAddress': companyAddress,
      'shippingAddress': shippingAddress,
      'notes': notes,
      'companyLogoUrl': companyLogoUrl,
      'isActive': isActive,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'updatedAt': updatedAt.millisecondsSinceEpoch,
    };
  }

  Map<String, dynamic> toUpdateMap() {
    return <String, dynamic>{
      'salutation': salutation,
      'clientName': clientName,
      'email': email,
      'password': password,
      'mobileNumber': mobileNumber,
      'gender': gender,
      'changeLanguage': changeLanguage,
      'profilePictureUrl': profilePictureUrl,
      'loginAllowed': loginAllowed,
      'receiveEmailNotifications': receiveEmailNotifications,
      'companyName': companyName,
      'officialWebsite': officialWebsite,
      'gstVatNumber': gstVatNumber,
      'officePhoneNo': officePhoneNo,
      'country': country?.toMap(),
      'state': state?.toMap(),
      'city': city?.toMap(),
      'postalCode': postalCode,
      'createdBy': createdBy,
      'companyAddress': companyAddress,
      'shippingAddress': shippingAddress,
      'notes': notes,
      'companyLogoUrl': companyLogoUrl,
      'isActive': isActive,
      'updatedAt': updatedAt.millisecondsSinceEpoch,
    };
  }

  factory ClientModel.fromMap(String uid, Map<String, dynamic> map) {
    return ClientModel(
      uid: uid,
      salutation:
          map['salutation'] != null ? map['salutation'] as String : null,
      clientName: map['clientName'] as String,
      email: map['email'] as String,
      password: map['password'] as String,
      mobileNumber: map['mobileNumber'] as String,
      gender: map['gender'] != null ? map['gender'] as String : null,
      changeLanguage: map['changeLanguage'] != null
          ? map['changeLanguage'] as String
          : null,
      profilePictureUrl: map['profilePictureUrl'] != null
          ? map['profilePictureUrl'] as String
          : null,
      loginAllowed: map['loginAllowed'] as bool,
      receiveEmailNotifications: map['receiveEmailNotifications'] as bool,
      companyName: map['companyName'] as String,
      officialWebsite: map['officialWebsite'] != null
          ? map['officialWebsite'] as String
          : null,
      gstVatNumber:
          map['gstVatNumber'] != null ? map['gstVatNumber'] as String : null,
      officePhoneNo:
          map['officePhoneNo'] != null ? map['officePhoneNo'] as String : null,
      country: map['country'] != null
          ? RegionModel.fromRefMap(map['country'] as Map<String, dynamic>)
          : null,
      state: map['state'] != null
          ? StateModel.fromMap(map['state'] as Map<String, dynamic>)
          : null,
      city: map['city'] != null
          ? CityModel.fromMap(map['city'] as Map<String, dynamic>)
          : null,
      postalCode:
          map['postalCode'] != null ? map['postalCode'] as String : null,
      createdBy: map['createdBy'] != null ? map['createdBy'] as String : null,
      companyAddress: map['companyAddress'] != null
          ? map['companyAddress'] as String
          : null,
      shippingAddress: map['shippingAddress'] != null
          ? map['shippingAddress'] as String
          : null,
      notes: map['notes'] != null ? map['notes'] as String : null,
      companyLogoUrl: map['companyLogoUrl'] != null
          ? map['companyLogoUrl'] as String
          : null,
      isActive: map['isActive'] as bool,
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt'] as int),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(map['updatedAt'] as int),
    );
  }

  String toJson() => json.encode(toMap());

  factory ClientModel.fromJson(String uid, String source) =>
      ClientModel.fromMap(uid, json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'ClientModel(uid: $uid, salutation: $salutation, clientName: $clientName, email: $email, password: $password, mobileNumber: $mobileNumber, gender: $gender, changeLanguage: $changeLanguage, profilePictureUrl: $profilePictureUrl, loginAllowed: $loginAllowed, receiveEmailNotifications: $receiveEmailNotifications, companyName: $companyName, officialWebsite: $officialWebsite, gstVatNumber: $gstVatNumber, officePhoneNo: $officePhoneNo, country: $country, state: $state, city: $city, postalCode: $postalCode, createdBy: $createdBy, companyAddress: $companyAddress, shippingAddress: $shippingAddress, notes: $notes, companyLogoUrl: $companyLogoUrl, isActive: $isActive, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(covariant ClientModel other) {
    if (identical(this, other)) return true;

    return other.uid == uid &&
        other.salutation == salutation &&
        other.clientName == clientName &&
        other.email == email &&
        other.password == password &&
        other.mobileNumber == mobileNumber &&
        other.gender == gender &&
        other.changeLanguage == changeLanguage &&
        other.profilePictureUrl == profilePictureUrl &&
        other.loginAllowed == loginAllowed &&
        other.receiveEmailNotifications == receiveEmailNotifications &&
        other.companyName == companyName &&
        other.officialWebsite == officialWebsite &&
        other.gstVatNumber == gstVatNumber &&
        other.officePhoneNo == officePhoneNo &&
        other.country == country &&
        other.state == state &&
        other.city == city &&
        other.postalCode == postalCode &&
        other.createdBy == createdBy &&
        other.companyAddress == companyAddress &&
        other.shippingAddress == shippingAddress &&
        other.notes == notes &&
        other.companyLogoUrl == companyLogoUrl &&
        other.isActive == isActive &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return uid.hashCode ^
        salutation.hashCode ^
        clientName.hashCode ^
        email.hashCode ^
        password.hashCode ^
        mobileNumber.hashCode ^
        gender.hashCode ^
        changeLanguage.hashCode ^
        profilePictureUrl.hashCode ^
        loginAllowed.hashCode ^
        receiveEmailNotifications.hashCode ^
        companyName.hashCode ^
        officialWebsite.hashCode ^
        gstVatNumber.hashCode ^
        officePhoneNo.hashCode ^
        country.hashCode ^
        state.hashCode ^
        city.hashCode ^
        postalCode.hashCode ^
        createdBy.hashCode ^
        companyAddress.hashCode ^
        shippingAddress.hashCode ^
        notes.hashCode ^
        companyLogoUrl.hashCode ^
        isActive.hashCode ^
        createdAt.hashCode ^
        updatedAt.hashCode;
  }
}
