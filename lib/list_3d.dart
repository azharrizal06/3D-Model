import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:tridproject/room_3D.dart';

class List3D extends StatelessWidget {
  List3D({super.key});
  void buildCategoryWidget(String category) {
    switch (category) {
      case 'Mobil':
        Get.to(() => Room3d(image: "toyota_gr_supra.glb"));
        break;
      case 'city':
        Get.to(() => Room3d(image: "neighbourhood_city_modular_lowpoly.glb"));
        break;
      case 'Arsitektur':
        Get.to(() => Room3d(image: "coloured_apartment_-_unita_3.glb"));
        break;
      case 'Fashion':
        Get.to(() => Room3d(image: "striped__harmony__dress.glb"));
        break;
      case 'Home':
        Get.to(() => Room3d(image: "red_house.glb"));
        break;
      case 'Universitas':
        Get.to(() => Room3d(image: "hotel.glb"));
        break;
      default:
        Get.snackbar("Error", "Kategori tidak dikenali");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: Center(child: const Text("List 3D"))),
      body: GridView(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 2 / 3,
          crossAxisCount: 2,
        ),
        children: [
          customcard("Mobil", "assets/car.png"),
          customcard("city", "assets/city.png"),
          customcard("Arsitektur", "assets/desainHome.png"),
          customcard("Fashion", "assets/dress.png"),
          customcard("Home", "assets/home.png"),
          customcard("Universitas", "assets/scool.png"),
        ],
      ),
    );
  }

  Widget customcard(String title, String image) {
    return GestureDetector(
      onTap: () {
        buildCategoryWidget(title);
      },
      child: Card(
        color: Colors.white,
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Image.asset(image, fit: BoxFit.cover),
              ),
            ),
            Text(title),
          ],
        ),
      ),
    );
  }
}
