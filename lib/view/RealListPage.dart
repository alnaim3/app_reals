import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Controller/OrdersController.dart';
import '../Controller/RealController.dart';
import '../models/RealModel.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class RealListPage extends StatelessWidget {
  final RealController controller = Get.put(RealController());
  final OrdersController ordersController = Get.put(OrdersController());

  RealListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = Colors.deepPurple;
    final accentColor = Colors.purpleAccent;

    // ==== SHOW FILTER SHEET ====
    void showFilterSheet() {
      final minController = TextEditingController(
          text: controller.minPrice.value?.toString() ?? '');
      final maxController = TextEditingController(
          text: controller.maxPrice.value?.toString() ?? '');

      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        builder: (context) => Padding(
          padding:
          EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Filter",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                // ==== MIN PRICE ====
                TextField(
                  controller: minController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                      labelText: "Min Price", border: OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                // ==== MAX PRICE ====
                TextField(
                  controller: maxController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                      labelText: "Max Price", border: OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                // ==== CITY DROPDOWN ====
                Obx(
                      () => DropdownButtonFormField<City>(
                    value: controller.selectedCity.value,
                    decoration: const InputDecoration(
                        labelText: "Select City", border: OutlineInputBorder()),
                    items: controller.cities.map((city) {
                      return DropdownMenuItem<City>(
                        value: city,
                        child: Text(city.name ?? ''),
                      );
                    }).toList(),
                    onChanged: (value) {
                      controller.selectedCity.value = value;
                      controller.selectedSubCity.value = null;
                    },
                  ),
                ),
                const SizedBox(height: 12),
                // ==== SUBCITY DROPDOWN ====
                Obx(
                      () {
                    final filteredSubCities = controller.subCities
                        .where((sub) =>
                    controller.selectedCity.value == null ||
                        sub.ctiysId == controller.selectedCity.value?.id)
                        .toList();

                    return DropdownButtonFormField<SubCity>(
                      value: controller.selectedSubCity.value,
                      decoration: const InputDecoration(
                          labelText: "Select SubCity",
                          border: OutlineInputBorder()),
                      items: filteredSubCities.map((sub) {
                        return DropdownMenuItem<SubCity>(
                          value: sub,
                          child: Text(sub.name ?? ''),
                        );
                      }).toList(),
                      onChanged: (value) {
                        controller.selectedSubCity.value = value;
                      },
                    );
                  },
                ),
                const SizedBox(height: 12),
                // ==== TYPE DROPDOWN ====
                Obx(
                      () => DropdownButtonFormField<Type>(
                    value: controller.selectedType.value,
                    decoration: const InputDecoration(
                        labelText: "Select Type", border: OutlineInputBorder()),
                    items: controller.types.map((type) {
                      return DropdownMenuItem<Type>(
                        value: type,
                        child: Text(type.name ?? ''),
                      );
                    }).toList(),
                    onChanged: (value) {
                      controller.selectedType.value = value;
                    },
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          controller.clearFilters();
                          Navigator.pop(context);
                        },
                        child: const Text("Clear"),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          // ===== تصحيح قراءة السعر =====
                          controller.minPrice.value = minController.text.isEmpty
                              ? null
                              : double.tryParse(
                              minController.text
                                  .replaceAll(',', '')
                                  .trim());
                          controller.maxPrice.value = maxController.text.isEmpty
                              ? null
                              : double.tryParse(
                              maxController.text
                                  .replaceAll(',', '')
                                  .trim());

                          controller.applyFilters();
                          Navigator.pop(context);
                        },
                        child: const Text("Apply"),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    }

    // ==== SHOW DETAILS DIALOG ====
    void showDetailsDialog(Real real) {
      final pageController = PageController();
      showDialog(
        context: context,
        barrierDismissible: true,
        builder: (context) => Dialog(
          insetPadding: EdgeInsets.zero,
          backgroundColor: Colors.white,
          child: SizedBox(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            child: Column(
              children: [
                if (real.images.isNotEmpty)
                  SizedBox(
                    height: 250,
                    child: Stack(
                      children: [
                        PageView.builder(
                          controller: pageController,
                          itemCount: real.images.length,
                          itemBuilder: (context, index) {
                            return Image.network(
                              "https://clinicss.online/images/images/${real.images[index].name}",
                              fit: BoxFit.cover,
                              width: double.infinity,
                            );
                          },
                        ),
                        Positioned(
                          top: 40,
                          left: 16,
                          child: CircleAvatar(
                            backgroundColor: Colors.black45,
                            child: IconButton(
                              icon:
                              const Icon(Icons.close, color: Colors.white),
                              onPressed: () => Navigator.pop(context),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 10,
                          left: 0,
                          right: 0,
                          child: Center(
                            child: SmoothPageIndicator(
                              controller: pageController,
                              count: real.images.length,
                              effect: const ExpandingDotsEffect(
                                activeDotColor: Colors.deepPurple,
                                dotColor: Colors.grey,
                                dotHeight: 8,
                                dotWidth: 8,
                                spacing: 6,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                real.name ?? "",
                                style: const TextStyle(
                                    fontSize: 20, fontWeight: FontWeight.bold),
                              ),
                            ),
                            Text(
                              "${real.price ?? '0'} SAR",
                              style: const TextStyle(
                                  fontSize: 18,
                                  color: Colors.deepPurple,
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(Icons.location_on,
                                size: 16, color: Colors.grey),
                            const SizedBox(width: 4),
                            Text(
                              real.ctiys?.name ?? "",
                              style: const TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Card(
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ListTile(
                            leading: const Icon(Icons.home),
                            title: Text(real.types?.name ?? ""),
                            subtitle: const Text("Property Type"),
                          ),
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          "Details",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          real.details ?? "No description available",
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                          blurRadius: 10,
                          color: Colors.black.withOpacity(0.1)),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {},
                          child: const Text("Contact"),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            ordersController.createOrder(real.id!);
                          },
                          child: const Text("Buy Now"),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: isDark ? Colors.grey[900] : Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.deepPurple.shade100,
        title: const Text("Filter"),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_alt),
            onPressed: showFilterSheet,
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final displayList = controller.filteredList.isNotEmpty
            ? controller.filteredList
            : controller.realList;

        if (displayList.isEmpty) {
          return const Center(child: Text("No properties found"));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: displayList.length,
          itemBuilder: (context, index) {
            final real = displayList[index];
            final pageController = PageController();

            return GestureDetector(
              child: Card(
                margin: const EdgeInsets.only(bottom: 16),
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                color: isDark ? Colors.grey[850] : Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (real.images.isNotEmpty)
                      SizedBox(
                        height: 250,
                        child: Stack(
                          children: [
                            PageView.builder(
                              controller: pageController,
                              itemCount: real.images.length,
                              itemBuilder: (context, imgIndex) {
                                return ClipRRect(
                                  borderRadius: const BorderRadius.vertical(
                                      top: Radius.circular(16)),
                                  child: Image.network(
                                    "https://clinicss.online/images/images/${real.images[imgIndex].name}",
                                    fit: BoxFit.cover,
                                    width: double.infinity,
                                  ),
                                );
                              },
                            ),
                            Positioned(
                              bottom: 12,
                              right: 12,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [primaryColor, accentColor],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  "${real.price ?? '0'} SAR",
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            real.name ?? "No Type",
                            style: TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 18,
                                color: primaryColor),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.location_on,
                                      size: 16, color: Colors.grey),
                                  const SizedBox(width: 4),
                                  Text(
                                    "${real.ctiys?.name ?? ''} • ${real.subcitys?.name ?? ''}",
                                    style:
                                    Theme.of(context).textTheme.headlineMedium,
                                  ),
                                ],
                              ),
                              Text(
                                real.types?.name ?? "",
                                style:
                                Theme.of(context).textTheme.headlineMedium,
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                backgroundColor: primaryColor,
                              ),
                              onPressed: () {
                                showDetailsDialog(real);
                              },
                              child: Text(
                                'View_Details'.tr,
                                style:
                                Theme.of(context).textTheme.displayMedium,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
