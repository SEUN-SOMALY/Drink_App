import 'package:drink_app/view/view/Home_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/home_controller.dart';
import '../../model/coffe_model.dart';

const Color espressoBrown = Color(0xFF4A2C2A);
const Color caramelGold = Color(0xFFC89B3F);

class DrinkDetailScreen extends StatelessWidget {
  final Drink drink;
  final HomeController controller = Get.find<HomeController>();

  DrinkDetailScreen({super.key, required this.drink});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: gradientTopColor,
        title: Text(drink.name ?? "Drink Detail"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Image with Hero & Favorite Button ---
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(22),
                  child: Hero(
                    tag: "drink_${drink.id}",
                    child: SizedBox(
                      width: double.infinity,
                      height: 300,
                      child: Image.network(
                        drink.image ?? "",
                        fit: BoxFit.fitHeight, // fills the width and height
                        errorBuilder: (context, _, __) =>
                            const Icon(Icons.broken_image, size: 40),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Obx(() {
                    final isFav = controller.favorites.any(
                      (item) => item.id == drink.id,
                    );
                    return GestureDetector(
                      onTap: () => controller.toggleFavorite(
                        drink,
                        openFavorites: false,
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.8),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          isFav ? Icons.favorite : Icons.favorite_border,
                          color: isFav ? Colors.red : espressoBrown,
                          size: 28,
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // --- Name ---
            Text(
              drink.name ?? "",
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: espressoBrown,
              ),
            ),
            const SizedBox(height: 8),

            // --- Price ---
            Text(
              "\$${drink.price}",
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: caramelGold,
              ),
            ),
            const SizedBox(height: 16),

            // --- Description ---
            Text(
              "${drink.description}",
              style: const TextStyle(
                fontSize: 16,
                color: espressoBrown,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 24),

            // --- Add to Cart Button ---
            Center(
              child: ElevatedButton.icon(
                onPressed: () => controller.addToCart(drink, openCart: true),
                icon: const Icon(Icons.add_shopping_cart),
                label: const Text("Add to Cart"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFD5AFA1),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
