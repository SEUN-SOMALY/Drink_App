import 'package:drink_app/view/view/Cart_tab.dart';
import 'package:drink_app/view/view/detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/home_controller.dart';
import '../../model/coffe_model.dart';
import '../../service/api_service.dart';

const Color espressoBrown = Color(0xFF4A2C2A);
const Color darkText = Color(0xFF3D3D3D);

class HomeTab extends StatelessWidget {
  HomeTab({super.key});

  final ApiService apiService = ApiService();
  final HomeController controller = Get.find<HomeController>();

  final List<Map<String, dynamic>> categories = const [
    {
      "icon":
          "https://i.pinimg.com/1200x/38/77/8d/38778d89077930689df340813b83b55e.jpg",
      "label": "Coffee",
    },
    {
      "icon":
          "https://i.pinimg.com/736x/f1/a1/f6/f1a1f63cc5256a31f070778963da7a0a.jpg",
      "label": "Matcha",
    },
    {
      "icon":
          "https://i.pinimg.com/1200x/ad/99/a3/ad99a3db9f17865d5a884da45e3e854e.jpg",
      "label": "Milk Tea",
    },
    {
      "icon":
          "https://i.pinimg.com/1200x/91/4d/45/914d45dd756ccd6008272afb36f72c8f.jpg",
      "label": "Tea Lemon",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: FutureBuilder<List<Drink>>(
          future: apiService.getApi(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(color: espressoBrown),
              );
            }

            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(child: Text("No data available"));
            }

            final drinks = snapshot.data!;

            return CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      _buildHeader(),
                      const SizedBox(height: 16),
                      _buildSearchBar(),
                      const SizedBox(height: 24),
                      _buildSectionTitle("Categories"),
                      const SizedBox(height: 12),
                      _buildCenteredCategoriesList(),
                      const SizedBox(height: 20),
                      _buildSectionHeader("Special Coffee"),
                      const SizedBox(height: 12),
                      _buildSpecialCoffeeList(drinks),
                      const SizedBox(height: 30),
                      _buildSectionHeader("Popular Drinks"),
                      const SizedBox(height: 12),
                    ]),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  sliver: SliverGrid(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final drink = drinks[index];
                      return _buildDrinkCard(drink);
                    }, childCount: drinks.length),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 18,
                          childAspectRatio: 0.75,
                        ),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 30)),
              ],
            );
          },
        ),
      ),
    );
  }

  /// --- Header with Shopping Cart Badge ---
  Widget _buildHeader() => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Enjoy your",
            style: TextStyle(
              color: darkText,
              fontSize: 22,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            "Morning Coffee!!",
            style: TextStyle(
              color: espressoBrown,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      // Shopping Cart Icon with badge
      GestureDetector(
        onTap: () {
          // Navigate to CartTab
          Get.to(() => CartTab());
        },
        child: Stack(
          children: [
            const Icon(
              Icons.shopping_cart_outlined,
              size: 30,
              color: espressoBrown,
            ),
            Positioned(
              right: 0,
              top: 0,
              child: Obx(() {
                int total = controller.cart.length;
                if (total == 0) return const SizedBox.shrink();
                return Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '$total',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    ],
  );

  Widget _buildSearchBar() => Container(
    height: 48,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.15),
          blurRadius: 8,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    padding: const EdgeInsets.symmetric(horizontal: 14),
    child: const TextField(
      decoration: InputDecoration(
        hintText: "Search something",
        border: InputBorder.none,
        icon: Icon(Icons.search, color: espressoBrown),
      ),
    ),
  );

  Widget _buildSectionTitle(String title) => Text(
    title,
    style: const TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.bold,
      color: espressoBrown,
    ),
  );

  Widget _buildSectionHeader(String title) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: espressoBrown,
        ),
      ),
      const Text(
        "See all",
        style: TextStyle(color: espressoBrown, fontWeight: FontWeight.w500),
      ),
    ],
  );

  Widget _buildCenteredCategoriesList() => SizedBox(
    height: 90,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: categories.map((item) => CategoryButton(item: item)).toList(),
    ),
  );

  Widget _buildDrinkCard(Drink drink) => GestureDetector(
    onTap: () => Get.to(() => DrinkDetailScreen(drink: drink)),
    child: Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(22),
                ),
                child: Hero(
                  tag: "drink_${drink.id}",
                  child: AspectRatio(
                    aspectRatio: 6 / 4,
                    child: Image.network(
                      "${drink.image}",
                      fit: BoxFit.contain,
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
                    onTap: () =>
                        controller.toggleFavorite(drink, openFavorites: false),
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.8),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isFav ? Icons.favorite : Icons.favorite_border,
                        color: isFav ? Colors.red : espressoBrown,
                        size: 22,
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${drink.name}",
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: espressoBrown,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "${drink.description}",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: espressoBrown,
                    fontSize: 13,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "\$${drink.price}",
                      style: const TextStyle(
                        color: espressoBrown,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        controller.addToCart(drink, openCart: false);
                        Get.snackbar(
                          "Added to Cart",
                          "${drink.name} has been added to your cart",
                          snackPosition: SnackPosition.BOTTOM,
                          backgroundColor: Color(0xFFD5AFA1),
                          colorText: Color(0xFF3D3D3D),
                          duration: const Duration(seconds: 2),
                        );
                      },
                      child: const Icon(
                        Icons.add_circle,
                        color: espressoBrown,
                        size: 26,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );

  Widget _buildSpecialCoffeeList(List<Drink> drinks) => SizedBox(
    height: 250,
    child: ListView.separated(
      scrollDirection: Axis.horizontal,
      itemCount: drinks.length,
      separatorBuilder: (_, __) => const SizedBox(width: 16),
      itemBuilder: (context, i) =>
          SizedBox(width: 180, child: _buildDrinkCard(drinks[i])),
    ),
  );
}

class CategoryButton extends StatelessWidget {
  final Map<String, dynamic> item;
  const CategoryButton({super.key, required this.item});

  @override
  Widget build(BuildContext context) => Container(
    width: 80,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.2),
          blurRadius: 8,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          height: 40,
          width: 40,
          child: Image.network(
            item["icon"],
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) =>
                const Icon(Icons.broken_image, color: espressoBrown),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          item["label"],
          style: const TextStyle(
            color: espressoBrown,
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
      ],
    ),
  );
}
