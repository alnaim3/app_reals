import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../Models/Offer.dart';

class OfferController extends GetxController {
  var offers = <Offer>[].obs;       // العروض بعد الفلترة
  var allOffers = <Offer>[];        // كل العروض
  var isLoading = false.obs;

  // ===== FILTERS =====
  var selectedType = Rxn<Type>();
  var selectedCity = Rxn<City>();
  var selectedSubCity = Rxn<SubCity>();
  var minPrice = RxnDouble();
  var maxPrice = RxnDouble();

  var types = <Type>[].obs;
  var cities = <City>[].obs;
  var subCities = <SubCity>[].obs;

  final String apiUrl = "https://clinicss.online/api/show";

  @override
  void onInit() {
    super.onInit();
    fetchOffers();
  }

  Future<void> fetchOffers() async {
    try {
      isLoading.value = true;
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);

        allOffers = data.map((e) => Offer.fromJson(e)).toList();
        offers.assignAll(allOffers);

        // ===== إزالة التكرار حسب الـ id =====
        List<T> removeDuplicatesById<T>(List<T> list, int Function(T) getId) {
          final seen = <int>{};
          final result = <T>[];
          for (var item in list) {
            if (!seen.contains(getId(item))) {
              seen.add(getId(item));
              result.add(item);
            }
          }
          return result;
        }

        types.assignAll(removeDuplicatesById(
          allOffers.map((e) => e.types).whereType<Type>().toList(),
              (type) => type.id!,
        ));

        cities.assignAll(removeDuplicatesById(
          allOffers.map((e) => e.ctiys).whereType<City>().toList(),
              (city) => city.id!,
        ));

        subCities.assignAll(removeDuplicatesById(
          allOffers.map((e) => e.subcitys).whereType<SubCity>().toList(),
              (sub) => sub.id!,
        ));
      } else {
        Get.snackbar("Error", "Failed to load offers");
      }
    } catch (e) {
      Get.snackbar("Exception", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void applyFilters() {
    offers.assignAll(allOffers.where((offer) {
      final double offerPrice =
          double.tryParse((offer.price ?? '0').replaceAll(',', '')) ?? 0;

      final typeOk =
          selectedType.value == null || offer.types?.id == selectedType.value?.id;
      final cityOk =
          selectedCity.value == null || offer.ctiys?.id == selectedCity.value?.id;
      final subCityOk =
          selectedSubCity.value == null || offer.subcitys?.id == selectedSubCity.value?.id;
      final minOk = minPrice.value == null || offerPrice >= minPrice.value!;
      final maxOk = maxPrice.value == null || offerPrice <= maxPrice.value!;

      return typeOk && cityOk && subCityOk && minOk && maxOk;
    }).toList());
  }

  void clearFilters() {
    selectedType.value = null;
    selectedCity.value = null;
    selectedSubCity.value = null;
    minPrice.value = null;
    maxPrice.value = null;
    offers.assignAll(allOffers);
  }
}
