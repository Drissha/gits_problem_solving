import 'package:get/get.dart';

import '../controllers/soal_3_controller.dart';

class Soal3Binding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<Soal3Controller>(
      () => Soal3Controller(),
    );
  }
}
