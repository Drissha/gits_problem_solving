import 'package:get/get.dart';

import '../controllers/soal_2_controller.dart';

class Soal2Binding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<Soal2Controller>(
      () => Soal2Controller(),
    );
  }
}
