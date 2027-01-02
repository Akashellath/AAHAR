
import 'dart:async';

import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthController extends GetxController {

  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Current authenticated user
  final Rxn<User> currentUser = Rxn<User>();

  // Initial authentication loading state
  final RxBool isLoading = true.obs;

  late StreamSubscription<User?> _authSubscription;

  @override
  void onInit() {
    super.onInit();

    _authSubscription = _auth.authStateChanges().listen(
      (User? user) {

        currentUser.value = user;

        isLoading.value = false;

        if (user != null) {
          print('USER LOGGED IN: ${user.email}');
        } else {
          print('USER LOGGED OUT');
        }
      },
      onError: (error) {
        print('AUTH ERROR: $error');
        isLoading.value = false;
      },
    );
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
