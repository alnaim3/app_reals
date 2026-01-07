import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:reals/view/OrderDetailsPage.dart';
import '../Controller/OrdersController.dart';

class OrdersPage extends StatelessWidget {
  OrdersPage({super.key});

  final OrdersController controller = Get.put(OrdersController());
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colors.background,
      body: CustomScrollView(
        slivers: [

          /// ===== Sticky Search & Filter =====
          SliverAppBar(
            pinned: true,
            floating: false,
            automaticallyImplyLeading: false,
            backgroundColor: colors.background,
            elevation: 2,
            toolbarHeight: 90,
            flexibleSpace: Padding(
              padding: const EdgeInsets.all(8),
              child: Card(
                elevation: 1,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Row(
                    children: [

                      /// Search
                      Expanded(
                        flex: 2,
                        child: TextField(
                          controller: searchController,
                          decoration: const InputDecoration(
                            hintText: "Search...",
                            prefixIcon:
                            Icon(Icons.search, size: 20),
                            isDense: true,
                            border: OutlineInputBorder(),
                          ),
                          onChanged: controller.filterOrders,
                        ),
                      ),

                      const SizedBox(width: 8),

                      /// Status Filter
                      Expanded(
                        child: Obx(() {
                          final statusOptions = [
                            "All",
                            "pending",
                            "approved",
                            "blocked"
                          ];

                          return DropdownButtonFormField<String>(
                            value: controller.selectedStatus.value ?? "All",
                            isDense: true,
                            decoration: const InputDecoration(
                              isDense: true,
                              border: OutlineInputBorder(),
                            ),
                            items: statusOptions.map((status) {
                              return DropdownMenuItem(
                                value: status,
                                child: Text(
                                  status,
                                  style:
                                  const TextStyle(fontSize: 13),
                                ),
                              );
                            }).toList(),
                            onChanged: (value) {
                              controller.applyStatusFilter(
                                value == "All" ? null : value,
                              );
                            },
                          );
                        }),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          /// ===== Orders List =====
          Obx(() {
            if (controller.isLoading.value) {
              return const SliverFillRemaining(
                child: Center(child: CircularProgressIndicator()),
              );
            }

            if (controller.filteredOrders.isEmpty) {
              return const SliverFillRemaining(
                child: Center(child: Text("No orders found")),
              );
            }

            return SliverList(
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  final order = controller.filteredOrders[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    child: GestureDetector(
                      onTap: () {
                        Get.to(() =>
                            OrderDetailsPage(order: order));
                      },
                      child: _OrderCard(order: order),
                    ),
                  );
                },
                childCount: controller.filteredOrders.length,
              ),
            );
          }),
        ],
      ),
    );
  }
}


class _OrderCard extends StatelessWidget {
  final order;
  const _OrderCard({required this.order});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 350),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: colors.shadow.withOpacity(0.2),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// HEADER
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: colors.primaryContainer,
                  child: Icon(
                    Icons.home_work_outlined,
                    color: colors.primary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    order.real?.name ?? "Unknown Property",
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: colors.onSurface,
                    ),
                  ),
                ),
                _StatusBadge(status: order.status),
              ],
            ),
            const SizedBox(height: 12),

            /// CLIENT
            Row(
              children: [
                Icon(Icons.person_outline, size: 18, color: colors.primary),
                const SizedBox(width: 6),
                Text(order.client?.name ?? "Unknown Client",
                    style: theme.textTheme.bodyMedium),
              ],
            ),
            const SizedBox(height: 6),

            /// PHONE
            Row(
              children: [
                Icon(Icons.phone_outlined, size: 18, color: colors.primary),
                const SizedBox(width: 6),
                Text(order.client?.phone ?? "-", style: theme.textTheme.bodyMedium),
              ],
            ),
            const SizedBox(height: 10),

            /// FOOTER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Order ID: #${order.id}",
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onSurface.withOpacity(0.7),
                  ),
                ),
                Icon(Icons.arrow_forward_ios_rounded, size: 16, color: colors.outline),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String status;
  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color textColor;

    switch (status.toLowerCase()) {
      case 'approved':
        bgColor = Colors.green.withOpacity(0.2);
        textColor = Colors.green.shade800;
        break;
      case 'blocked':
        bgColor = Colors.red.withOpacity(0.2);
        textColor = Colors.red.shade700;
        break;
      case 'pending':
      default:
        bgColor = Colors.orange.withOpacity(0.2);
        textColor = Colors.orange.shade800;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status.toUpperCase(),
        style: TextStyle(
          color: textColor,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
