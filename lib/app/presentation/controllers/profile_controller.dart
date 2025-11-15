import 'package:get/get.dart';

class ProfileController extends GetxController {
  final RxString name = 'John Doe'.obs;
  final RxString email = 'john.doe@example.com'.obs;
  final RxString profileImageUrl =
      'https://www.gravatar.com/avatar/00000000000000000000000000000000?d=mp&f=y'.obs;

  void logout() {
    // In a real app, you would handle logout logic here.
    // For now, we'll just show a snackbar.
    Get.snackbar(
      'Logged Out',
      'You have been successfully logged out.',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
