
import 'package:aahar/modules/custormer%20screen/login_screen.dart';
import 'package:aahar/modules/custormer%20screen/screens/customer_main_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';

class RegisterController extends GetxController {

  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Text controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // Loading state
  final isLoading = false.obs;

  // Password visibility
  final isPasswordHidden = true.obs;
  final isConfirmPasswordHidden = true.obs;


  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  // Toggle password visibility
  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  // Toggle confirm password visibility
  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordHidden.value =
        !isConfirmPasswordHidden.value;
  }

void validateRegistration() {

  String name = nameController.text.trim();
  String email = emailController.text.trim();
  String password = passwordController.text;
  String confirmPassword = confirmPasswordController.text;

  // Check empty fields
  if (name.isEmpty ||
      email.isEmpty ||
      password.isEmpty ||
      confirmPassword.isEmpty) {

    Get.snackbar(
      'Required',
      'Please fill all fields',
    );
    return;
  }

  // Check email format
  if (!GetUtils.isEmail(email)) {
    Get.snackbar(
      'Invalid Email',
      'Please enter a valid email address',
    );
    return;
  }

  // Check password length
  if (password.length < 6) {
    Get.snackbar(
      'Weak Password',
      'Password must contain at least 6 characters',
    );
    return;
  }

  // Check password matching
  if (password != confirmPassword) {
    Get.snackbar(
      'Password Mismatch',
      'Passwords do not match',
    );
    return;
  }

  register();
}


Future<void> register() async {
  try {
    isLoading.value = true;

    await _auth.createUserWithEmailAndPassword(
      email: emailController.text.trim(),
      password: passwordController.text,
    );
    await FirebaseAuth.instance.currentUser!
    .updateDisplayName(nameController.text.trim());
await _auth.currentUser?.reload();

print('USER NAME: ${_auth.currentUser?.displayName}');
print('USER EMAIL: ${_auth.currentUser?.email}');
    
    
 Get.offAll(() => CustomerMainScreen());

Get.snackbar(
  'Success',
  'Your AAHAR account has been created!',
);

  } on FirebaseAuthException catch (e) {

    String message;

    switch (e.code) {
      case 'email-already-in-use':
        message = 'This email is already registered.';
        break;

      case 'weak-password':
        message = 'Please choose a stronger password.';
        break;

      case 'invalid-email':
        message = 'Please enter a valid email address.';
        break;

      default:
        message = e.message ?? 'Registration failed.';
    }

    Get.snackbar('Registration Failed', message);

  } finally {
    isLoading.value = false;
  }
}


}
