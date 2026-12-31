import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnboardingController extends GetxController {

  // Controls onboarding pages
  final PageController pageController = PageController();

  // Reactive current page
  final RxInt currentPage = 0.obs;

  // Called when the page changes
  void onPageChanged(int index) {
    currentPage.value = index;
  }

void nextPage() {
  if (!isLastPage) {
    pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }
}
  // Checks whether the user is on the last page
  bool get isLastPage => currentPage.value == 2;
  void skipOnboarding() {
  pageController.animateToPage(
    2,
    duration: const Duration(milliseconds: 300),
    curve: Curves.easeInOut,
  );
}

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}