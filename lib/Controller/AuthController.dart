import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class AuthController extends GetxController {
  var isLoading = false.obs;
  final boxx = GetStorage(); // لتخزين التوكن محلياً

  Future<void> login(String email, String password) async {
    isLoading.value = true;
    final url = Uri.parse("https://clinicss.online/api/apilogin"); // ضع رابط الـ API الخاص بك
    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "password": password}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final token = data['token'];
        if (token != null) {
          await boxx.write("token", token); // حفظ التوكن
          print("token");
          print( boxx.read("token"));
          Get.snackbar("Success", "Logged in successfully!");
          Get.offAllNamed("/home");
        } else {
          Get.snackbar("Error", "Token not found in response.");
        }
      } else {
        Get.snackbar("Error", "Invalid credentials");
      }
    } catch (e) {
      Get.snackbar("Error", "Something went wrong: $e");
    } finally {
      isLoading.value = false;
    }
  }

  String? get token => boxx.read("token");

  void logout() {
    boxx.remove("token");
    Get.offAllNamed("/login");
  }
}
