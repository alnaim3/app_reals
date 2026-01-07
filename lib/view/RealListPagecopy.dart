import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Controller/RealController.dart';
import '../models/RealModel.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class RealListPage extends StatelessWidget {
  final RealController controller = Get.put(RealController());

   RealListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        } else if (controller.realList.isEmpty) {
          return const Center(child: Text("No properties found"));
        } else {
          return ListView.builder(
            padding: EdgeInsets.all(12),
            itemCount: controller.realList.length,
            itemBuilder: (context, index) {
              final real = controller.realList[index];
              final pageController = PageController();

              Color getStatusColor(String? status) {
                switch (status) {
                  case "approved":
                    return Colors.green;
                  case "pending":
                    return Colors.orange;
                  case "blocked":
                    return Colors.red;
                  default:
                    return Colors.grey;
                }
              }


              return GestureDetector(

                child: Card(
                  margin: EdgeInsets.only(bottom: 16),
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  if (real.images != null && real.images!.isNotEmpty)
                  SizedBox(
                  height: 250,




                  child: Stack(
                    children: [
                      PageView.builder(
                        controller: pageController,
                        itemCount: real.images!.length,
                        itemBuilder: (context, index) {
                          return Image.network(
                            "https://clinicss.online/images/images/${real.images![index].name}",
                            fit: BoxFit.cover,
                          );
                        },
                      ),

                      Positioned(
                        bottom: 10,
                        left: 0,
                        right: 0,
                        child: Center(
                          child: SmoothPageIndicator(
                            controller: pageController,
                            count: real.images!.length,
                            effect: ExpandingDotsEffect(),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 12,
                        right: 12,
                        child: Container(
                          padding:
                          const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.deepPurple,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            "${real.price ?? '0'} SAR",
                            style: const TextStyle(
                                color: Colors.white, fontWeight: FontWeight.bold),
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

                            /// ===== TYPE =====
                            Text(
                              real.name ?? "No Type",
                              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                fontWeight: FontWeight.bold, color: Colors.deepPurple,
                              ),
                            ),

                            const SizedBox(height: 6),




                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(


                                    "${real.ctiys?.name ?? ''} • ${real.subcitys?.name ?? ''}",
                                    style: Theme.of(context).textTheme.headlineMedium,
                                  ),
                                ),
                                Text(
                                  real.types?.name ?? "",
                                  style:Theme.of(context).textTheme.headlineMedium,
                                ),
                              ],
                            ),
                            /// ===== LOCATION =====




                          const SizedBox(height: 8),

                            /// ===== NAME & PRICE =====





                        /// ===== ACTION BUTTON =====
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                elevation: 0,
                                backgroundColor: Theme.of(context).colorScheme.primary,
                                foregroundColor: Colors.white,
                                minimumSize: const Size(double.infinity, 50),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                textStyle: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),

                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    barrierDismissible: true,
                                    builder: (context) {
                                      return Dialog(
                                        insetPadding: EdgeInsets.zero,
                                        backgroundColor: Colors.white,
                                        child: SizedBox(
                                          width: MediaQuery.of(context).size.width,
                                          height: MediaQuery.of(context).size.height,
                                          child: Column(
                                            children: [
                                              if (real.images != null && real.images!.isNotEmpty)
                                                SizedBox(
                                                  height: 250,
                                                  child: Stack(
                                                    children: [
                                                      PageView.builder(
                                                        controller: pageController,
                                                        itemCount: real.images!.length,
                                                        itemBuilder: (context, index) {
                                                          return Image.network(
                                                            "https://clinicss.online/images/images/${real.images![index].name}",
                                                            fit: BoxFit.cover,
                                                          );
                                                        },
                                                      ),

                                            Positioned( top: 40, left: 16, child: CircleAvatar( backgroundColor: Colors.black45, child: IconButton( icon: const Icon(Icons.close, color: Colors.white), onPressed: () => Navigator.pop(context), ), ), ),
                                                      Positioned(
                                                        bottom: 12,
                                                        right: 12,
                                                        child: Container(
                                                          padding:
                                                          const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                                          decoration: BoxDecoration(
                                                            color: Colors.green,
                                                            borderRadius: BorderRadius.circular(8),
                                                          ),
                                                          child: Text(
                                                            "${real.price ?? '0'} SAR",
                                                            style: const TextStyle(
                                                                color: Colors.white, fontWeight: FontWeight.bold),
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
                                                            count: real.images!.length,
                                                            effect: ExpandingDotsEffect(),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),


                                              /// ===== CONTENT =====
                                              Expanded(
                                                child: SingleChildScrollView(
                                                  padding: const EdgeInsets.all(16),
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [

                                                      /// Title & Price
                                                      Row(
                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                        children: [
                                                          Expanded(
                                                            child: Text(
                                                              real.name ?? "",
                                                              style: const TextStyle(
                                                                fontSize: 20,
                                                                fontWeight: FontWeight.bold,
                                                              ),
                                                            ),
                                                          ),
                                                          Text(
                                                            "${real.price ?? '0'} SAR",
                                                            style: const TextStyle(
                                                              fontSize: 18,
                                                              color: Colors.green,
                                                              fontWeight: FontWeight.bold,
                                                            ),
                                                          ),
                                                        ],
                                                      ),

                                                      const SizedBox(height: 8),

                                                      /// Location
                                                      Row(
                                                        children: [
                                                          const Icon(Icons.location_on, size: 16, color: Colors.grey),
                                                          const SizedBox(width: 4),
                                                          Text(
                                                            real.ctiys?.name ?? "",
                                                            style: const TextStyle(color: Colors.grey),
                                                          ),
                                                        ],
                                                      ),

                                                      const SizedBox(height: 16),

                                                      /// Type Card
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

                                                      /// Description
                                                      const Text(
                                                        "Details",
                                                        style: TextStyle(
                                                          fontSize: 16,
                                                          fontWeight: FontWeight.bold,
                                                        ),
                                                      ),
                                                      const SizedBox(height: 8),
                                                      Text(
                                                        real.becuse ?? "No description available",
                                                        style: const TextStyle(color: Colors.grey),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),

                                              /// ===== BOTTOM ACTIONS =====
                                              Container(
                                                padding: const EdgeInsets.all(16),
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  boxShadow: [
                                                    BoxShadow(
                                                      blurRadius: 10,
                                                      color: Colors.black.withOpacity(0.1),
                                                    ),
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
                                                        onPressed: () {},
                                                        child: const Text("Buy Now"),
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



                                },


                                child: Text("View Details")




                          )
                        )
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              );
            },
          );
        }
      }),



    );
  }
}
