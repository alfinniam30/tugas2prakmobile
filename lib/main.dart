import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'controller/cart_controller.dart';
import 'routes/app_pages.dart';
import 'routes/app_routes.dart';

void main() {

  // REGISTER CART CONTROLLER
  Get.put(CartController());
  FlutterError.onError = (FlutterErrorDetails details) {
  FlutterError.dumpErrorToConsole(details);
};
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'GetX App',
      debugShowCheckedModeBanner: false,

      initialRoute: AppRoutes.products,
      getPages: AppPages.routes,
    );
  }
}