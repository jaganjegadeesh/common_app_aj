// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';
import 'package:flutter/foundation.dart';
import '/constants/constants.dart';
import '/models/models.dart';

class LeadModel {
  final String? uid;
  final int? leadNumber;
  final String? salutation;
  final String leadName;
  final String leadEmail;
  final LeadSource leadSource;
  final String leadCategory;
  final double leadValue;
  final bool allowFollowUp;
  final String leadStatus;
  final List<FileModel> attachments;
  final String notes;
  final String? companyName;
  final String? companyWebsite;
  final String? companyMobile;
  final RegionModel? companyCountry;
  final StateModel? companyState;
  final CityModel? companyCity;
  final String? companyAddress;
  final String? companyZipCode;
  final String? createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  LeadModel({
    this.uid,
    this.leadNumber,
    this.salutation,
    required this.leadName,
    required this.leadEmail,
    required this.leadSource,
    required this.leadCategory,
    required this.leadValue,
    required this.allowFollowUp,
    required this.leadStatus,
    required this.attachments,
    required this.notes,
    this.companyName,
    this.companyWebsite,
    this.companyMobile,
    this.companyCountry,
    this.companyState,
    this.companyCity,
    this.companyAddress,
    this.companyZipCode,
    this.createdBy,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  LeadModel copyWith({
    String? uid,
    String? leadNumber,
    String? salutation,
    String? leadName,
    String? leadEmail,
    LeadSource? leadSource,
    String? leadCategory,
    double? leadValue,
    bool? allowFollowUp,
    String? leadStatus,
    List<FileModel>? attachments,
    String? notes,
    String? companyName,
    String? companyWebsite,
    String? companyMobile,
    RegionModel? companyCountry,
    StateModel? companyState,
    CityModel? companyCity,
    String? companyAddress,
    String? companyZipCode,
    String? createdBy,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return LeadModel(
      uid: uid ?? this.uid,
      leadNumber: leadNumber != null ? int.parse(leadNumber) : this.leadNumber,
      salutation: salutation ?? this.salutation,
      leadName: leadName ?? this.leadName,
      leadEmail: leadEmail ?? this.leadEmail,
      leadSource: leadSource ?? this.leadSource,
      leadCategory: leadCategory ?? this.leadCategory,
      leadValue: leadValue ?? this.leadValue,
      allowFollowUp: allowFollowUp ?? this.allowFollowUp,
      leadStatus: leadStatus ?? this.leadStatus,
      attachments: attachments ?? this.attachments,
      notes: notes ?? this.notes,
      companyName: companyName ?? this.companyName,
      companyWebsite: companyWebsite ?? this.companyWebsite,
      companyMobile: companyMobile ?? this.companyMobile,
      companyCountry: companyCountry ?? this.companyCountry,
      companyState: companyState ?? this.companyState,
      companyCity: companyCity ?? this.companyCity,
      companyAddress: companyAddress ?? this.companyAddress,
      companyZipCode: companyZipCode ?? this.companyZipCode,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'salutation': salutation,
      'leadName': leadName,
      'leadEmail': leadEmail,
      'leadSource': leadSource.name,
      'leadCategory': leadCategory,
      'leadValue': leadValue,
      'allowFollowUp': allowFollowUp,
      'leadStatus': leadStatus,
      'attachments': attachments.map((x) => x.toMap()).toList(),
      'notes': notes,
      'companyName': companyName,
      'companyWebsite': companyWebsite,
      'companyMobile': companyMobile,
      'companyCountry': companyCountry?.toMap(),
      'companyState': companyState?.toMap(),
      'companyCity': companyCity?.toMap(),
      'companyAddress': companyAddress,
      'companyZipCode': companyZipCode,
      'createdBy': createdBy,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'updatedAt': updatedAt.millisecondsSinceEpoch,
    };
  }

  Map<String, dynamic> toUpdateMap() {
    return <String, dynamic>{
      'salutation': salutation,
      'leadName': leadName,
      'leadEmail': leadEmail,
      'leadSource': leadSource.name,
      'leadCategory': leadCategory,
      'leadValue': leadValue,
      'allowFollowUp': allowFollowUp,
      'leadStatus': leadStatus,
      'attachments': attachments.map((x) => x.toMap()).toList(),
      'notes': notes,
      'companyName': companyName,
      'companyWebsite': companyWebsite,
      'companyMobile': companyMobile,
      'companyCountry': companyCountry?.toMap(),
      'companyState': companyState?.toMap(),
      'companyCity': companyCity?.toMap(),
      'companyAddress': companyAddress,
      'companyZipCode': companyZipCode,
      'updatedAt': updatedAt.millisecondsSinceEpoch,
    };
  }

  factory LeadModel.fromMap(String uid, Map<String, dynamic> map) {
    return LeadModel(
      uid: uid,
      leadNumber: map['leadNumber'] != null ? map['leadNumber'] as int : null,
      salutation:
          map['salutation'] != null ? map['salutation'] as String : null,
      leadName: map['leadName'] as String,
      leadEmail: map['leadEmail'] as String,
      leadSource: LeadSource.values.byName(map['leadSource'] as String),
      leadCategory: map['leadCategory'] as String,
      leadValue: map['leadValue'] as double,
      allowFollowUp: map['allowFollowUp'] as bool,
      leadStatus: map['leadStatus'] as String,
      attachments: List<FileModel>.from(
        (map['attachments'] as List).map<FileModel>(
          (x) => FileModel.fromMap(x as Map<String, dynamic>),
        ),
      ),
      notes: map['notes'] as String,
      companyName:
          map['companyName'] != null ? map['companyName'] as String : null,
      companyWebsite: map['companyWebsite'] != null
          ? map['companyWebsite'] as String
          : null,
      companyMobile:
          map['companyMobile'] != null ? map['companyMobile'] as String : null,
      companyCountry: map['companyCountry'] != null
          ? RegionModel.fromRefMap(map['companyCountry'])
          : null,
      companyState: map['companyState'] != null
          ? StateModel.fromMap(map['companyState'])
          : null,
      companyCity: map['companyCity'] != null
          ? CityModel.fromMap(map['companyCity'])
          : null,
      companyAddress: map['companyAddress'] != null
          ? map['companyAddress'] as String
          : null,
      companyZipCode: map['companyZipCode'] != null
          ? map['companyZipCode'] as String
          : null,
      createdBy: map['createdBy'] != null ? map['createdBy'] as String : null,
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt'] as int),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(map['updatedAt'] as int),
    );
  }

  String toJson() => json.encode(toMap());

  factory LeadModel.fromJson(String uid, String source) =>
      LeadModel.fromMap(uid, json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'LeadModel(uid: $uid, leadNumber: $leadNumber, salutation: $salutation, leadName: $leadName, leadEmail: $leadEmail, leadSource: $leadSource, leadCategory: $leadCategory, leadValue: $leadValue, allowFollowUp: $allowFollowUp, leadStatus: $leadStatus, attachments: $attachments, notes: $notes, companyName: $companyName, companyWebsite: $companyWebsite, companyMobile: $companyMobile, companyCountry: $companyCountry, companyState: $companyState, companyCity: $companyCity, companyAddress: $companyAddress, companyZipCode: $companyZipCode, createdBy: $createdBy, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(covariant LeadModel other) {
    if (identical(this, other)) return true;

    return other.uid == uid &&
        other.leadNumber == leadNumber &&
        other.salutation == salutation &&
        other.leadName == leadName &&
        other.leadEmail == leadEmail &&
        other.leadSource == leadSource &&
        other.leadCategory == leadCategory &&
        other.leadValue == leadValue &&
        other.allowFollowUp == allowFollowUp &&
        other.leadStatus == leadStatus &&
        listEquals(other.attachments, attachments) &&
        other.notes == notes &&
        other.companyName == companyName &&
        other.companyWebsite == companyWebsite &&
        other.companyMobile == companyMobile &&
        other.companyCountry == companyCountry &&
        other.companyState == companyState &&
        other.companyCity == companyCity &&
        other.companyAddress == companyAddress &&
        other.companyZipCode == companyZipCode &&
        other.createdBy == createdBy &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return uid.hashCode ^
        leadNumber.hashCode ^
        salutation.hashCode ^
        leadName.hashCode ^
        leadEmail.hashCode ^
        leadSource.hashCode ^
        leadCategory.hashCode ^
        leadValue.hashCode ^
        allowFollowUp.hashCode ^
        leadStatus.hashCode ^
        attachments.hashCode ^
        notes.hashCode ^
        companyName.hashCode ^
        companyWebsite.hashCode ^
        companyMobile.hashCode ^
        companyCountry.hashCode ^
        companyState.hashCode ^
        companyCity.hashCode ^
        companyAddress.hashCode ^
        companyZipCode.hashCode ^
        createdBy.hashCode ^
        createdAt.hashCode ^
        updatedAt.hashCode;
  }
}
