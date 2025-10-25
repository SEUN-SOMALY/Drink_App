import 'package:drink_app/controller/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// Color definitions based on the desired dark/light scheme
const Color selectedIconBrown = Color(
  0xFF6B3E3C,
); // Dark brown for the selected icon
const Color unselectedIconGray = Color(
  0xFFC0C0C0,
); // Light gray for unselected icons

class CustomBottomNav extends StatelessWidget {
  final HomeController controller = Get.find<HomeController>();

  CustomBottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      // Container style to match the floating white rounded bar with shadow
      height: 70,
      margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(35), // Fully rounded corners
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          // Adjusted padding for a clean look
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                // Icon 0: Home (Set as selected/dark brown)
                _buildNavItem(Icons.home_rounded, 0),
                // Icon 1: Favorite Outline (Unselected/light gray)
                _buildNavItem(Icons.favorite_border_rounded, 1),
                // Icon 2: Person Outline (Unselected/light gray)
                _buildNavItem(Icons.person_outline_rounded, 2),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, int index) {
    // Check if the current item is the one selected in the controller
    final bool isCurrentlySelected = controller.selectedIndex.value == index;

    // Apply the colors: dark brown for the selected index, light gray for others.
    Color iconColor = isCurrentlySelected
        ? selectedIconBrown
        : unselectedIconGray;

    return GestureDetector(
      onTap: () => controller.updateSelectedIndex(index),
      child: Padding(
        padding: const EdgeInsets.all(10), // Consistent touch padding
        child: Icon(
          icon,
          color: iconColor,
          size: 30, // Large icon size for prominence
        ),
      ),
    );
  }
}
