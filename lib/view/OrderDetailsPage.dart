import 'package:flutter/material.dart';
import '../Models/Order.dart';

class OrderDetailsPage extends StatelessWidget {
  final OrderModel order;

  const OrderDetailsPage({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      appBar: AppBar(
        title: const Text("Order Details"),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _headerCard(),
            const SizedBox(height: 20),
            _sectionCard(
              title: "Property Information",
              icon: Icons.home_work_rounded,
              children: [
                _infoTile(Icons.location_city, "Property", order.real?.name),
                _infoTile(Icons.attach_money, "Price", order.real?.price),
                _infoTile(Icons.place, "Location", order.real?.loca),
              ],
            ),
            const SizedBox(height: 16),
            _sectionCard(
              title: "Client Information",
              icon: Icons.person_rounded,
              children: [
                _infoTile(Icons.person, "Name", order.client?.name),
                _infoTile(Icons.phone, "Phone", order.client?.phone),
                _infoTile(Icons.email, "Email", order.client?.email),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /* ================= HEADER ================= */

  Widget _headerCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF4A6CF7), Color(0xFF6A8DFF)],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Order ID",
            style: TextStyle(color: Colors.white70),
          ),
          Text(
            "#${order.id}",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          _statusChip(order.status),
        ],
      ),
    );
  }

  /* ================= SECTION CARD ================= */

  Widget _sectionCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Colors.blue),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Divider(),
            ...children,
          ],
        ),
      ),
    );
  }

  /* ================= INFO TILE ================= */

  Widget _infoTile(IconData icon, String label, String? value) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: Colors.grey.shade600),
      title: Text(
        label,
        style: const TextStyle(fontSize: 13, color: Colors.grey),
      ),
      subtitle: Text(
        value ?? "-",
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
      ),
    );
  }

  /* ================= STATUS CHIP ================= */

  Widget _statusChip(String? status) {
    Color color;

    switch (status) {
      case "approved":
        color = Colors.green;
        break;
      case "pending":
        color = Colors.orange;
        break;
      case "rejected":
        color = Colors.red;
        break;
      default:
        color = Colors.grey;
    }

    return Chip(
      label: Text(
        status ?? "unknown",
        style: const TextStyle(color: Colors.white),
      ),
      backgroundColor: color,
    );
  }
}
