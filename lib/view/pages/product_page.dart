import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'cart_page.dart';

import '../../controller/cart_controller.dart';
import '../../controller/product_controller.dart';
import '../../routes/app_routes.dart';
import '../../view/widgets/product_card.dart';

class ProductPage extends StatelessWidget {
  ProductPage({super.key});

  final ProductController controller = Get.find<ProductController>();
  final CartController cartController = Get.find<CartController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Home Page'),
        actions: [
          Obx(
            () => Padding(
              padding: const EdgeInsets.only(right: 12),

              child: GestureDetector(
                onTap: () {
                  Get.to(() => CartPage());
                },

                child: Stack(
                  alignment: Alignment.center,

                  children: [
                    const Icon(
                      Icons.shopping_cart,
                      size: 30,
                    ),

                    if (cartController.itemCount > 0)
                      Positioned(
                        right: 0,
                        top: 8,

                        child: Container(
                          padding: const EdgeInsets.all(4),

                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),

                          child: Text(
                            cartController.itemCount.toString(),

                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(12),

        child: Obx(() {
          if (controller.isLoading) {
            return const Center(
              child: CircularProgressIndicator(
                color: Colors.blueGrey,
              ),
            );
          }

          return GridView.builder(
            itemCount: controller.products.length,

            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 0.55,
            ),

            itemBuilder: (context, index) {
              return ProductCard(
                product: controller.products[index],
                onTap: () {
                  Get.toNamed(
                    AppRoutes.detail,
                    arguments: controller.products[index],
                  );
                },
              );
            },
          );
        }),
      ),
    );
  }
}