import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/home_controller.dart';
import 'Home_tab.dart';
import 'Favorites_tab.dart';
import 'Admin_tab.dart';

// --- COLOR DEFINITIONS ---
const Color selectedIconDark = Color(0xFF4A2C2A);
const Color unselectedIconGray = Color(0xFF8D8D8D);
const Color navBarBackground = Colors.white;

// --- BACKGROUND GRADIENT COLORS ---
const Color gradientTopColor = Color(0xFFD5AFA1);
const Color gradientBottomColor = Color(0xFFF5EFE6);

class HomeScreen extends StatelessWidget {
  final HomeController controller = Get.put(HomeController());

  final pages = [
    HomeTab(),
    FavoritesTab(),
    AdminTab(name: '', email: '', imageUrl: ''),
  ];

  void _onItemTapped(int index) {
    controller.updateSelectedIndex(index);
  }

  Widget _buildNavItem(int index, int currentNavIndex) {
    bool isSelected = index == currentNavIndex;
    Color iconColor = isSelected ? selectedIconDark : unselectedIconGray;

    IconData displayIcon;
    switch (index) {
      case 0:
        displayIcon = isSelected ? Icons.home_filled : Icons.home_outlined;
        break;
      case 1:
        displayIcon = isSelected ? Icons.favorite : Icons.favorite_border;
        break;
      case 2:
        displayIcon = isSelected ? Icons.person : Icons.person_outline;
        break;
      default:
        displayIcon = Icons.error;
    }

    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(35),
        splashColor: selectedIconDark.withOpacity(0.2),
        onTap: () => _onItemTapped(index),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            child: Icon(
              displayIcon,
              color: iconColor,
              size: isSelected ? 30 : 26,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      int selectedPageIndex = controller.selectedIndex.value;

      return Scaffold(
        extendBody: true,

        // Body with gradient background
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [gradientTopColor, gradientBottomColor],
            ),
          ),
          child: pages[selectedPageIndex],
        ),

        // Floating Bottom Navigation Bar
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.only(left: 20, right: 20, bottom: 5),
          child: Container(
            height: 70,
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 251, 228, 216),
              borderRadius: BorderRadius.circular(40),

              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 25,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(
                pages.length,
                (index) => _buildNavItem(index, selectedPageIndex),
              ),
            ),
          ),
        ),
      );
    });
  }
}
