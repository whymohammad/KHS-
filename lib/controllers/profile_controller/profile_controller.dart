// ProfileController.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:khs/utils/colors.dart';

class ProfileController extends GetxController {
  RxString userName = ''.obs;
  RxString email = ''.obs;
  RxString mobileNumber = ''.obs;
  RxString address = ''.obs;
  RxString docID = ''.obs;

  void fetchUserName(String docId) async {
    try {
      DocumentSnapshot docSnapshot =
          await FirebaseFirestore.instance.collection('users').doc(docId).get();

      if (docSnapshot.exists) {
        userName.value = docSnapshot.get('fullName');
        email.value = docSnapshot.get('email');
        mobileNumber.value = docSnapshot.get('mobileNumber');
        address.value = docSnapshot.get('address');
        docID.value = docId;
      } else {
        // Handle the case where the document doesn't exist
        userName.value = 'User not found';
      }
    } catch (e) {
      // Handle any errors that occur during the fetch operation
      userName.value = 'Error';
    }
  }

  void updateProfile(String userId, String newFullName, String newMobileNumber,
      String newAddress) async {
    try {
      await FirebaseFirestore.instance.collection('users').doc(userId).update({
        'fullName': newFullName,
        'mobileNumber': newMobileNumber,
        'address': newAddress,
      });
      Get.snackbar(
        'Success',
        'Profile updated successfully',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: MyColors.primaryColor,
        colorText: MyColors.white,
      );
    } catch (error) {
      Get.snackbar('Error', 'Failed to update profile $error');
    }
  }
}
