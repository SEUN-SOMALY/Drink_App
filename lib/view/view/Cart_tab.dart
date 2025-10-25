import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/home_controller.dart';
import '../../model/coffe_model.dart'; // Ensure this model exists

import 'payment_screen.dart'; // Import the new PaymentScreen

const Color primaryRed = Color(0xFFD32F2F);
const Color darkText = Color(0xFF3D3D3D);
const Color cardBg = Colors.white;
const Color bgColor = Color(0xFFF9F6F2);

class CartTab extends StatelessWidget {
  CartTab({super.key});
  final HomeController controller = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: Color(0xFFD5AFA1),
        elevation: 0,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(
            Icons.arrow_back_ios,
            color: Color.fromARGB(255, 75, 28, 28),
            size: 20,
          ),
        ),
        centerTitle: true,
        title: const Text(
          'MY CART',
          style: TextStyle(
            color: Color.fromARGB(255, 75, 28, 28),
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: Obx(() {
        final cartItems = controller.cart;
        if (cartItems.isEmpty) {
          return const Center(
            child: Text(
              '🛒 Your cart is empty',
              style: TextStyle(color: darkText, fontSize: 18),
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              // Cart items
              Container(
                width: double.infinity,
                height: 380,
                child: ListView.builder(
                  // physics: const NeverScrollableScrollPhysics(),
                  itemCount: cartItems.length,
                  itemBuilder: (context, index) {
                    final item = cartItems[index];
                    return CartItemWidget(item: item, controller: controller);
                  },
                ),
              ),
              Spacer(),
              _buildPromoRow(),
              const SizedBox(height: 16),
              _buildTotals(),
              const SizedBox(height: 16),
              _buildCheckoutButton(),
            ],
          ),
        );
      }),
    );
  }

  // --- CartTab Helper Methods ---
  Widget _buildPromoRow() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              hintText: "Promo Code",
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 12,
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        SizedBox(
          width: 80,
          child: ElevatedButton(
            onPressed: () => Get.snackbar("Promo", "Promo code applied!"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFFD5AFA1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 12),
            ),
            child: const Text(
              "Apply",
              style: TextStyle(color: Color(0xFF3D3D3D)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTotals() {
    return Column(
      children: [
        _buildTotalRow("Sub Total", controller.totalPrice),
        _buildTotalRow("Shipping", 10.0),
        _buildTotalRow("Total", controller.totalPrice + 10.0, isBold: true),
      ],
    );
  }

  Widget _buildTotalRow(String label, double value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Obx(
            () => Text(
              "\$${controller.totalPrice.toStringAsFixed(2)}",
              style: TextStyle(
                fontSize: 14,
                fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckoutButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () => Get.to(() => const PaymentScreen()),
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFFD5AFA1),
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Text(
          "Finalize Order",
          style: TextStyle(fontSize: 16, color: Color(0xFF3D3D3D)),
        ),
      ),
    );
  }
}

// --- REACTIVE CART ITEM WIDGET ---
class CartItemWidget extends StatelessWidget {
  final Drink item;
  final HomeController controller;

  const CartItemWidget({
    super.key,
    required this.item,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final currentItem = controller.cart.firstWhereOrNull(
        (i) => i.id == item.id,
      );

      if (currentItem == null) return const SizedBox.shrink();

      return Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 8,
          ),
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              currentItem.image ?? "",
              width: 80,
              height: 100,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) =>
                  const Icon(Icons.broken_image, size: 40),
            ),
          ),
          title: Text(
            currentItem.name ?? "Unknown Item",
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          subtitle: Text(
            "\$${currentItem.price?.toStringAsFixed(2) ?? '0.00'}",
            style: const TextStyle(fontSize: 14, color: darkText),
          ),
          trailing: Container(
            width: 90,
            height: 30,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: () =>
                      controller.updateCartItemQuantity(currentItem.id, -1),
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4.0),
                    child: Icon(Icons.remove, size: 20),
                  ),
                ),
                Text(
                  "${currentItem.qty}",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                InkWell(
                  onTap: () =>
                      controller.updateCartItemQuantity(currentItem.id, 1),
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4.0),
                    child: Icon(Icons.add, size: 20),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
