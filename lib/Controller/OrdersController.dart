import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:reals/Controller/AuthController.dart';
import 'package:reals/view/OrdersPage.dart';
import '../Models/Order.dart';

class OrdersController extends GetxController {
  var orders = <OrderModel>[].obs;           // كل الأوردرات الأصلية
  var filteredOrders = <OrderModel>[].obs;   // الأوردرات بعد الفلترة أو البحث
  var isLoading = false.obs;

  final AuthController authControllers = Get.put(AuthController());

  late int realsId;

  final String apiUrl = 'https://clinicss.online/api/orders';

  /// ===== فلترة حسب الحالة =====
  var selectedStatus = RxnString(); // الحالة المختارة للفلترة

  @override
  void onInit() {
    fetchOrders();
    super.onInit();
  }

  /// ===== جلب الأوردرات =====
  Future<void> fetchOrders() async {
    String? token = authControllers.boxx.read("token");
    try {
      isLoading.value = true;
      final response = await http.get(Uri.parse(apiUrl), headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      });

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        orders.value = data.map((e) => OrderModel.fromJson(e)).toList();
        filteredOrders.value = orders;
      } else {
        Get.snackbar('Error', 'Failed to load orders');
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  /// ===== فلترة البحث + الحالة =====
  void filterOrders(String query) {
    List<OrderModel> temp = orders;

    // فلترة حسب الحالة
    if (selectedStatus.value != null && selectedStatus.value != "All") {
      temp = temp
          .where((o) =>
      o.status.toLowerCase() == selectedStatus.value!.toLowerCase())
          .toList();
    }

    // فلترة البحث
    if (query.isNotEmpty) {
      temp = temp.where((order) {
        final name = order.real?.name?.toLowerCase() ?? '';
        final client = order.client?.name?.toLowerCase() ?? '';
        return name.contains(query.toLowerCase()) ||
            client.contains(query.toLowerCase());
      }).toList();
    }

    filteredOrders.value = temp;
  }

  /// ===== تطبيق الفلتر حسب الحالة فقط =====
  void applyStatusFilter(String? status) {
    selectedStatus.value = status;
    filterOrders(''); // بدون بحث
  }

  /// ===== مسح الفلترة =====
  void clearFilters() {
    selectedStatus.value = null;
    filteredOrders.value = orders;
  }

  /// ===== إضافة أوردر جديد =====
  Future<void> createOrder(int realsId) async {
    String? token = authControllers.boxx.read("token");
    try {
      final uri = Uri.parse('https://clinicss.online/api/order');

      final response = await http.post(
        uri,
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'reals_id': realsId,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        Fluttertoast.showToast(
          msg: "تمت العملية بنجاح!",
          backgroundColor: Colors.black54,
          textColor: Colors.white,
          toastLength: Toast.LENGTH_SHORT,
        );
        Get.to(OrdersPage());
      } else {
        final data = jsonDecode(response.body);
        var mas = data["status"];
        print('Error ${response.statusCode}: ${response.body}');
        if (mas == 'success') {
          Get.snackbar(
            "نجاح",
            "تمت العملية بنجاح!",
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.black54,
            colorText: Colors.white,
            duration: const Duration(seconds: 2),
          );
          Get.to(OrdersPage());
        }
      }
    } catch (e) {
      print('Exception: $e');
    }
  }
}
