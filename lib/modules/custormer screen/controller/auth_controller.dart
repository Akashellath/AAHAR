
import 'dart:async';

import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthController extends GetxController {

  // Firebase Authentication instance
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Stores the currently logged-in user
  final Rxn<User> currentUser = Rxn<User>();

  // Firebase authentication state subscription
  late StreamSubscription<User?> _authSubscription;

  @override
  void onInit() {
    super.onInit();

    // Listen to Firebase authentication changes
    _authSubscription = _auth.authStateChanges().listen((User? user) {

      currentUser.value = user;

      if (user != null) {
        print('USER LOGGED IN: ${user.email}');
      } else {
        print('USER LOGGED OUT');
      }

    });
  }

Future<void> logout() async {
  try {
    await _auth.signOut();

    Get.snackbar(
      'Logged Out',
      'You have successfully logged out.',
    );
  } catch (e) {
    Get.snackbar(
      'Error',
      'Unable to logout. Please try again.',
    );
  }
}
  @override
  void onClose() {
    _authSubscription.cancel();
    super.onClose();
  }
}
