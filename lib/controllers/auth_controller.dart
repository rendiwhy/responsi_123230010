import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends GetxController {
  RxBool isLoggedIn = false.obs;
  RxString currentUsername = ''.obs;

  @override
  void onInit() {
    super.onInit();
    checkLoginStatus();
  }

  Future<void> checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    isLoggedIn.value = prefs.getBool('isLoggedIn') ?? false;
    if (isLoggedIn.value) {
      currentUsername.value = prefs.getString('username') ?? '';
    }
  }

  Future<bool> login(String username, String password) async {
    if (username.length < 5) {
      Get.snackbar('Error', 'Username minimal 5 karakter!');
      return false;
    }
    if (password != '123230010') {
      Get.snackbar('Error', 'Password salah! Gunakan NIM yang bikin ini.');
      return false;
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', true);
    await prefs.setString('username', username);

    isLoggedIn.value = true;
    currentUsername.value = username;
    return true;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    isLoggedIn.value = false;
    currentUsername.value = '';
    Get.offAllNamed('/login');
  }
}
