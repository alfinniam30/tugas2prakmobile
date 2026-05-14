import 'package:get/get.dart';
import '../model/product.dart';

class CartController extends GetxController {
  var cartItems = <Product>[].obs;

  void addToCart(Product product) {
    cartItems.add(product);
  }

  void removeFromCart(Product product) {
    cartItems.remove(product);
  }

  double get totalPrice {
    return cartItems.fold(
      0,
      (total, item) => total + item.price,
    );
  }

  int get itemCount => cartItems.length;
}