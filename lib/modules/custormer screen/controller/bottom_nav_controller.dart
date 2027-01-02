
import 'package:get/get.dart';

class BottomNavController extends GetxController {

  // Stores the currently selected bottom navigation index
  final RxInt selectedIndex = 0.obs;

  // Changes the selected screen
  void changeIndex(int index) {
    selectedIndex.value = index;
  }
}
