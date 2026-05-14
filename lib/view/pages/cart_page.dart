import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/cart_controller.dart';

class CartPage extends StatelessWidget {
  CartPage({super.key});

  final CartController cartController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Keranjang Belanja"),
      ),
      body: Obx(() {
        if (cartController.cartItems.isEmpty) {
          return const Center(
            child: Text("Keranjang masih kosong"),
          );
        }

        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: cartController.cartItems.length,
                itemBuilder: (context, index) {
                  final product = cartController.cartItems[index];

                  return ListTile(
                    leading: Image.network(
                      product.images.isNotEmpty
                          ? product.images[0]
                          : 'https://via.placeholder.com/150',

                      width: 50,
                      height: 50,
                    ),

                    title: Text(product.title),

                    subtitle: Text(
                      "Rp ${product.price}",
                    ),

                    trailing: IconButton(
                      icon: const Icon(Icons.delete),

                      onPressed: () {
                        cartController.removeFromCart(product);
                      },
                    ),
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),

              child: Text(
                "Total: Rp ${cartController.totalPrice}",

                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}