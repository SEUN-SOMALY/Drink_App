import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:animate_do/animate_do.dart';
import '../../controller/home_controller.dart';
import '../../model/coffe_model.dart';

const Color espressoBrown = Color(0xFF4A2C2A);
const Color caramelGold = Color(0xFFC89B3F);
const Color latteBeige = Color(0xFFF9F6F2);

class FavoritesTab extends StatelessWidget {
  final HomeController controller = Get.find<HomeController>();

  FavoritesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      // The background color for the entire tab area
      color: const Color.fromARGB(255, 238, 199, 174),
      child: Column(
        // <--- WRAP CONTENT IN A COLUMN
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- TITLE SECTION ---
          Padding(
            padding: const EdgeInsets.only(
              left: 20,
              right: 16,
              top: 50,
              bottom: 16,
            ),
            child: Text(
              "My Favorites",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: espressoBrown,
              ),
            ),
          ),
          // --- FAVORITES LIST CONTENT ---
          Expanded(
            // The ListView/Empty state must be inside an Expanded widget in the Column
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Obx(() {
                final favorites = controller.favorites;

                if (favorites.isEmpty) {
                  return _buildEmptyState();
                }

                return ListView.builder(
                  physics: const BouncingScrollPhysics(),
                  itemCount: favorites.length,
                  itemBuilder: (context, index) {
                    final drink = favorites[index];
                    return FadeInUp(
                      delay: Duration(milliseconds: 100 * index),
                      child: _buildFavoriteCard(drink),
                    );
                  },
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  // --- Empty State UI ---
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.network(
            "https://i.pinimg.com/originals/f2/ab/16/f2ab161502a5e08902456454a0a1bfa4.gif",
            height: 160,
          ),
          const SizedBox(height: 16),
          const Text(
            "No favorites yet ☕",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: espressoBrown,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "Add some coffee to your favorites!",
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  // --- Favorite Card (Smaller Image) ---
  Widget _buildFavoriteCard(Drink drink) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 255, 255, 255),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(255, 134, 4, 106).withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          // Smaller Drink Image
          ClipRRect(
            borderRadius: const BorderRadius.horizontal(
              left: Radius.circular(18),
            ),
            child: Image.network(
              "${drink.image}",
              width: 80,
              height: 80,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) => const Icon(
                Icons.broken_image,
                color: espressoBrown,
                size: 32,
              ),
            ),
          ),

          // Drink Info
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    drink.name ?? "Unnamed Drink",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: espressoBrown,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "\$${drink.price}",
                    style: const TextStyle(
                      color: caramelGold,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Favorite + Delete Buttons
          Row(
            children: [
              IconButton(
                icon: const Icon(
                  Icons.favorite,
                  color: Colors.redAccent,
                  size: 25,
                ),
                onPressed: () {
                  Get.snackbar(
                    "Favorite",
                    "${drink.name} is already in favorites ❤️",
                    backgroundColor: Colors.white,
                    colorText: espressoBrown,
                    snackPosition: SnackPosition.BOTTOM,
                    margin: const EdgeInsets.all(12),
                  );
                },
              ),
              IconButton(
                icon: const Icon(
                  Icons.delete_rounded,
                  color: espressoBrown,
                  size: 25,
                ),
                onPressed: () =>
                    controller.toggleFavorite(drink, openFavorites: true),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
