import 'package:flutter/material.dart';

import '/constants/constants.dart';
import '/models/models.dart';
import '/services/services.dart';

class DealStatusService {
  static final FirebaseConfig firebase = FirebaseConfig();

  static Future<void> createDealStatus(
      {required DealStatusModel dealStatus}) async {
    try {
      var cid = await Spdb.getCid();

      var lastOrderNumber = 0;
      var lastDoc = await firebase.users
          .doc(cid)
          .collection(Collections.dealStatus.name)
          .orderBy('orderNumber', descending: true)
          .limit(1)
          .get();

      if (lastDoc.docs.isNotEmpty) {
        lastOrderNumber = lastDoc.docs.first.data()['orderNumber'] ?? 0;
      }

      lastOrderNumber = lastOrderNumber + 1;

      var dealStatusMap = dealStatus.toMap();
      dealStatusMap['orderNumber'] = lastOrderNumber;

      await firebase.users
          .doc(cid)
          .collection(Collections.dealStatus.name)
          .add(dealStatusMap);
    } catch (e, st) {
      debugPrint("${e.toString()}, ${st.toString()}");
      throw 'Error creating dealStatus: $e';
    }
  }

  static Future<void> editDealStatus(
      {required String uid, required DealStatusModel dealStatus}) async {
    try {
      var cid = await Spdb.getCid();

      await firebase.users
          .doc(cid)
          .collection(Collections.dealStatus.name)
          .doc(uid)
          .update(dealStatus.toUpdateMap());
    } catch (e, st) {
      debugPrint("${e.toString()}, ${st.toString()}");
      throw 'Error updating dealStatus: $e';
    }
  }

  static Future<DealStatusModel> getDealStatus({required String uid}) async {
    try {
      var cid = await Spdb.getCid();
      var dealStatusDoc = await firebase.users
          .doc(cid)
          .collection(Collections.dealStatus.name)
          .doc(uid)
          .get();

      if (dealStatusDoc.exists) {
        var dealStatusData = dealStatusDoc.data();
        if (dealStatusData != null) {
          var dealStatus =
              DealStatusModel.fromMap(dealStatusDoc.id, dealStatusData);
          return dealStatus;
        } else {
          throw 'Deal Status data is empty';
        }
      } else {
        throw 'Deal Status not found';
      }
    } catch (e, st) {
      debugPrint("${e.toString()}, ${st.toString()}");
      throw 'Error creating dealStatus: $e';
    }
  }

  static Future<List<DealStatusModel>> getAllDealStatus() async {
    try {
      var cid = await Spdb.getCid();
      var querySnapshot = await firebase.users
          .doc(cid)
          .collection(Collections.dealStatus.name)
          .orderBy('orderNumber', descending: false)
          .get();

      List<DealStatusModel> dealStatus = querySnapshot.docs.map((doc) {
        return DealStatusModel.fromMap(doc.id, doc.data());
      }).toList();

      return dealStatus;
    } catch (e, st) {
      debugPrint("${e.toString()}, ${st.toString()}");
      throw 'Error fetching dealStatus: $e';
    }
  }

  static Future<void> updateDealStatusReorder(
      {required List<DealStatusModel> dealStatusList}) async {
    try {
      var cid = await Spdb.getCid();

      for (var i in dealStatusList) {
        await firebase.users
            .doc(cid)
            .collection(Collections.dealStatus.name)
            .doc(i.uid)
            .update({'orderNumber': i.orderNumber});
      }
    } catch (e, st) {
      debugPrint("${e.toString()}, ${st.toString()}");
      throw 'Error updating dealStatus: $e';
    }
  }
}
