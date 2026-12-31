import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class LoginController extends GetxController {

  final FirebaseAuth _auth = FirebaseAuth.instance;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final isLoading = false.obs;
   final RxBool isPasswordHidden = true.obs;
    void togglePasswordVisibility() {
  isPasswordHidden.value = !isPasswordHidden.value;
}

@override
void onClose() {
  emailController.dispose();
  passwordController.dispose();
  super.onClose();
}

Future<void> login() async {

  // Step 1: Get email and password
  String email = emailController.text.trim();
  String password = passwordController.text;

  // Step 2: Check empty fields
  if (email.isEmpty || password.isEmpty) {
    Get.snackbar(
      'Required',
      'Please enter email and password',
    );
    return;
  }

  // Step 3: Validate email format
  if (!GetUtils.isEmail(email)) {
    Get.snackbar(
      'Invalid Email',
      'Please enter a valid email address',
    );
    return;
  }

  // Step 4: Firebase login
  try {
    isLoading.value = true;

    await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    Get.snackbar(
      'Success',
      'Login successful!',
    );

  } on FirebaseAuthException catch (e) {

  String message;

  switch (e.code) {
    case 'user-not-found':
      message = 'No account found with this email.';
      break;

    case 'wrong-password':
      message = 'Incorrect password.';
      break;

    case 'invalid-credential':
      message = 'Email or password is incorrect.';
      break;

    case 'network-request-failed':
      message = 'Please check your internet connection.';
      break;

    default:
      message = e.message ?? 'Something went wrong.';
  }

  Get.snackbar('Login Failed', message);
}
}
}