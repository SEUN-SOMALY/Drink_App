import 'package:get/get.dart';
import '../model/coffe_model.dart';

class HomeController extends GetxController {
  var selectedIndex = 0.obs;
  var menu = <Drink>[].obs;
  var cart = <Drink>[].obs;
  var favorites = <Drink>[].obs;

  // --- Navigation ---
  void updateSelectedIndex(int index) {
    selectedIndex.value = index;
  }

  // --- Favorites ---
  void toggleFavorite(Drink drink, {bool openFavorites = false}) {
    if (favorites.any((item) => item.id == drink.id)) {
      favorites.removeWhere((item) => item.id == drink.id);
    } else {
      favorites.add(drink);
    }

    if (openFavorites) selectedIndex.value = 1; // Go to Favorites tab
  }

  // --- Cart Management ---
  void addToCart(Drink drink, {bool openCart = false}) {
    final index = cart.indexWhere((item) => item.id == drink.id);
    if (index == -1) {
      // Assuming the Drink added already has qty set to 1
      cart.add(drink);
    }
    if (openCart) selectedIndex.value = 2; // Go to Cart tab
  }

  void updateCartItemQuantity(dynamic id, int change) {
    final index = cart.indexWhere((item) => item.id == id);
    if (index != -1) {
      final newQty = (cart[index].qty ?? 1) + change;
      if (newQty <= 0) {
        removeFromCart(id);
      } else {
        cart[index].qty = newQty;
        // CRITICAL FIX: Manually refresh the list to trigger Obx updates
        // when an object's property inside the list changes.
        cart.refresh();
      }
    }
  }

  void removeFromCart(dynamic id) {
    // Changed parameter type from String to dynamic for consistency
    cart.removeWhere((item) => item.id == id);
  }

  // --- IMPLEMENTATION FOR CARTTAB DISPLAY ---
  /// Finds the current quantity of a specific item in the cart.
  int getQuantityForId(dynamic id) {
    if (id == null) return 0;

    // .firstWhere() searches for the item.
    // .orElse() returns a dummy Drink with qty: 0 if the item is not found,
    // which prevents a state error.
    final item = cart.firstWhere(
      (item) => item.id == id,
      orElse: () => Drink(id: id, name: '', price: 0.0, qty: 0, image: ''),
    );
    return item.qty ?? 0;
  }

  double get totalPrice =>
      cart.fold(0, (sum, item) => sum + (item.qty! * item.price!));
}
