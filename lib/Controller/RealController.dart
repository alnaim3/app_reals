import 'package:get/get.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/RealModel.dart';

class RealController extends GetxController {
  // ===== DATA =====
  var realList = <Real>[].obs;
  var filteredList = <Real>[].obs;
  var isLoading = true.obs;

  // ===== FILTER FLAGS =====
  var isFilterApplied = false.obs;

  // ===== PRICE FILTER =====
  var minPrice = RxnDouble();
  var maxPrice = RxnDouble();

  // ===== CITY FILTER =====
  var cities = <City>[].obs;
  var selectedCity = Rxn<City>();

  // ===== SUBCITY FILTER =====
  var subCities = <SubCity>[].obs;
  var selectedSubCity = Rxn<SubCity>();

  // ===== TYPE FILTER =====
  var types = <Type>[].obs;
  var selectedType = Rxn<Type>();

  final String apiUrl = "https://clinicss.online/api/real";

  @override
  void onInit() {
    super.onInit();
    fetchReals();
  }

  // ================= FETCH DATA =================
  void fetchReals() async {
    try {
      isLoading(true);

      final response = await http.get(
        Uri.parse(apiUrl),
        headers: {"Content-Type": "application/json"},
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        final reals = data.map((e) => Real.fromJson(e)).toList();

        realList.value = reals;

        // ===== Extract Cities =====
        final cityMap = <int, City>{};
        for (var real in reals) {
          if (real.ctiys?.id != null) {
            cityMap[real.ctiys!.id!] = real.ctiys!;
          }
        }
        cities.value = cityMap.values.toList();

        // ===== Extract Types =====
        final typeMap = <int, Type>{};
        for (var real in reals) {
          if (real.types?.id != null) {
            typeMap[real.types!.id!] = real.types!;
          }
        }
        types.value = typeMap.values.toList();

        // ===== Extract SubCities =====
        final subCityMap = <int, SubCity>{};
        for (var real in reals) {
          if (real.subcitys?.id != null) {
            subCityMap[real.subcitys!.id!] = real.subcitys!;
          }
        }
        subCities.value = subCityMap.values.toList();

        // أول مرة: بدون فلترة
        isFilterApplied.value = false;
        filteredList.clear();
      } else {
        print("Error: ${response.statusCode}");
      }
    } catch (e) {
      print("Exception: $e");
    } finally {
      isLoading(false);
    }
  }

  // ================= APPLY FILTER =================
  void applyFilters() {
     isFilterApplied.value = true;

     filteredList.value = realList.where((real) {
      // ===== 1. تحويل السعر لعدد ثابت =====
      double priceValue = 0;

      if (real.price != null) {
        if (real.price is num) {
          priceValue = (real.price as num).toDouble();
        } else if (real.price is String) {
          // إزالة الفواصل وأي مسافات
          priceValue = double.tryParse(real.price!.replaceAll(',', '').trim()) ?? 0;
        }
      }

      // ===== 2. التحقق من فلتر السعر =====
       bool minOk = minPrice.value == null || priceValue >= minPrice.value!;
       bool maxOk = maxPrice.value == null || priceValue <= maxPrice.value!;

      // ===== 3. التحقق من الفلاتر الأخرى =====
      bool cityOk = selectedCity.value == null || real.ctiys?.id == selectedCity.value!.id;
      bool subCityOk = selectedSubCity.value == null || real.subcitys?.id == selectedSubCity.value!.id;
      bool typeOk = selectedType.value == null || real.types?.id == selectedType.value!.id;

      return minOk && maxOk && cityOk && subCityOk && typeOk;
    }).toList();
  }




  // ================= CLEAR FILTER =================
  void clearFilters() {
    minPrice.value = null;
    maxPrice.value = null;
    selectedCity.value = null;
    selectedSubCity.value = null;
    selectedType.value = null;

    filteredList.clear();
    isFilterApplied.value = false;
  }
}
