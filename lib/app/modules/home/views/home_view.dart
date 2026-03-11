import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:gits_problem_solve/app/routes/app_pages.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('HomeView'), centerTitle: true),
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              ElevatedButton(
                onPressed: () => Get.toNamed(Routes.SOAL_1),
                child: Text("Soal_1"),
              ),
              ElevatedButton(
                onPressed: () => Get.toNamed(Routes.SOAL_2),
                child: Text("Soal_2"),
              ),
              ElevatedButton(
                onPressed: () => Get.toNamed(Routes.SOAL_3),
                child: Text("Soal_3"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
