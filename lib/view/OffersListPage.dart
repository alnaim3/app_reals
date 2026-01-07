import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../Controller/OfferController.dart';
import '../Models/Offer.dart';
import '../Controller/OrdersController.dart';

class OffersListPageUltimate extends StatefulWidget {
  const OffersListPageUltimate({super.key});

  @override
  State<OffersListPageUltimate> createState() => _OffersListPageUltimateState();
}

class _OffersListPageUltimateState extends State<OffersListPageUltimate> {
  final OfferController controller = Get.put(OfferController());
  final OrdersController ordersController = Get.put(OrdersController());
  final Map<int, bool> expandedCards = {};

  final List<Color> typeColors = [
    Colors.deepPurple,
    Colors.blue,
    Colors.green,
    Colors.orange,
    Colors.red,
    Colors.teal,
    Colors.brown,
  ];

  Color getColorForType(Type? type) {
    if (type == null) return Colors.deepPurple;
    int index = type.id! % typeColors.length;
    return typeColors[index];
  }

  @override
  void initState() {
    super.initState();
    controller.fetchOffers();
  }

  void showFilterSheet() {
    final minController =
    TextEditingController(text: controller.minPrice.value?.toString() ?? '');
    final maxController =
    TextEditingController(text: controller.maxPrice.value?.toString() ?? '');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: Container(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text("Filter Offers",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                TextField(
                  controller: minController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                      labelText: "Min Price", border: OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: maxController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                      labelText: "Max Price", border: OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                Obx(() => DropdownButtonFormField<City>(
                  value: controller.selectedCity.value,
                  decoration: const InputDecoration(
                      labelText: "Select City", border: OutlineInputBorder()),
                  items: controller.cities.map((city) {
                    return DropdownMenuItem<City>(
                        value: city, child: Text(city.name ?? ''));
                  }).toList(),
                  onChanged: (value) {
                    controller.selectedCity.value = value;
                    controller.selectedSubCity.value = null;
                  },
                )),
                const SizedBox(height: 12),
                Obx(() {
                  final filteredSubCities = controller.subCities
                      .where((sub) =>
                  controller.selectedCity.value == null ||
                      sub.ctiysId == controller.selectedCity.value?.id)
                      .toList();
                  return DropdownButtonFormField<SubCity>(
                    value: controller.selectedSubCity.value,
                    decoration: const InputDecoration(
                        labelText: "Select SubCity", border: OutlineInputBorder()),
                    items: filteredSubCities.map((sub) {
                      return DropdownMenuItem<SubCity>(
                          value: sub, child: Text(sub.name ?? ''));
                    }).toList(),
                    onChanged: (value) {
                      controller.selectedSubCity.value = value;
                    },
                  );
                }),
                const SizedBox(height: 12),
                Obx(() => DropdownButtonFormField<Type>(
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
                )),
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
                          controller.minPrice.value =
                              double.tryParse(minController.text);
                          controller.maxPrice.value =
                              double.tryParse(maxController.text);
                          controller.applyFilters();
                          Navigator.pop(context);
                        },
                        child: const Text("Apply"),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  void showDetailsDialog(Offer offer) {
    final pageController = PageController();
    final typeColor = getColorForType(offer.types);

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
              if (offer.images.isNotEmpty)
                SizedBox(
                  height: 250,
                  child: Stack(
                    children: [
                      PageView.builder(
                        controller: pageController,
                        itemCount: offer.images.length,
                        itemBuilder: (context, index) {
                          return Image.network(
                            "https://clinicss.online/images/images/${offer.images[index].name}",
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
                            icon: const Icon(Icons.close, color: Colors.white),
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
                            count: offer.images.length,
                            effect: ExpandingDotsEffect(
                              activeDotColor: typeColor,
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
                              offer.name ?? "",
                              style: const TextStyle(
                                  fontSize: 20, fontWeight: FontWeight.bold),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                  colors: [typeColor, typeColor.withOpacity(0.7)]),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              "${offer.price ?? '0'} SAR",
                              style: const TextStyle(
                                  color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.location_on, size: 16, color: Colors.grey),
                          const SizedBox(width: 4),
                          Text(
                            "${offer.ctiys?.name ?? ''} • ${offer.subcitys?.name ?? ''} • ${offer.types?.name ?? ''}",
                            style: const TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              backgroundColor: typeColor,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16))),
                          onPressed: () {
                            ordersController.createOrder(offer.id!);
                          },
                          child: const Text("Buy Now"),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? Colors.grey[900] : Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.deepPurple.shade100,
        title: const Text("Filter Offers"),
        actions: [
          IconButton(icon: const Icon(Icons.filter_alt), onPressed: showFilterSheet)
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final displayList = controller.offers;

        if (displayList.isEmpty) {
          return const Center(child: Text("No offers found"));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: displayList.length,
          itemBuilder: (context, index) {
            final offer = displayList[index];
            final pageController = PageController();
            expandedCards[index] ??= false;
            final typeColor = getColorForType(offer.types);

            return AnimatedContainer(
              duration: const Duration(milliseconds: 350),
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: isDark ? Colors.grey[850] : Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black26,
                      blurRadius: 6,
                      offset: const Offset(2, 2))
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (offer.images.isNotEmpty)
                    Stack(
                      children: [
                        SizedBox(
                          height: 220,
                          child: PageView.builder(
                            controller: pageController,
                            itemCount: offer.images.length,
                            itemBuilder: (context, imgIndex) {
                              return ClipRRect(
                                borderRadius:
                                const BorderRadius.vertical(top: Radius.circular(16)),
                                child: Image.network(
                                  "https://clinicss.online/images/images/${offer.images[imgIndex].name}",
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                ),
                              );
                            },
                          ),
                        ),
                        Positioned(
                          bottom: 12,
                          right: 12,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                  colors: [typeColor, typeColor.withOpacity(0.7)]),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              "${offer.price ?? '0'} SAR",
                              style: const TextStyle(
                                  color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ],
                    ),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          offer.name ?? "No Name",
                          style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: typeColor),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          "${offer.ctiys?.name ?? ''} • ${offer.subcitys?.name ?? ''} • ${offer.types?.name ?? ''}",
                          style:  Theme.of(context).textTheme.headlineMedium
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                                backgroundColor: typeColor,
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16))),
                            onPressed: () => showDetailsDialog(offer),
                            child:  Text('View_Details'.tr, style: Theme.of(context).textTheme.displayMedium,),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      }),
    );
  }
}
