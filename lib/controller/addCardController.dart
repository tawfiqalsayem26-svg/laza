

import 'package:get/get.dart';
import 'package:flutter/material.dart';

class AddCardController extends GetxController {
  // --- Payment Method Selection State ---
  final selectedMethod = 'card'.obs; // 'card', 'paypal', or 'bank'

  void selectMethod(String method) {
    selectedMethod.value = method;
  }

  // --- Form Field States  ---
  final cardOwner = ''.obs;
  final cardNumber = ''.obs;
  final expDate = ''.obs;
  final cvv = ''.obs;



  void addCard() {
    //  Basic Validation (check if fields are not empty)
    if (cardOwner.isEmpty || cardNumber.isEmpty || expDate.isEmpty || cvv.isEmpty) {
      Get.snackbar(
        'Error',
        'Please fill in all card details.',
        backgroundColor: Colors.red.shade100,
      );
      return;
    }

    //  Process the data (call an API to save the card)


    //  Show success message and navigate back
    Get.snackbar(
      'Success!',
      'New card added successfully.',
      backgroundColor: Colors.green.shade100,
    );
    Get.back(); //  return to the previous screen after success
  }
}