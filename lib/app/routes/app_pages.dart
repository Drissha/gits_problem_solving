import 'package:get/get.dart';

import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/soal_1/bindings/soal_1_binding.dart';
import '../modules/soal_1/views/soal_1_view.dart';
import '../modules/soal_2/bindings/soal_2_binding.dart';
import '../modules/soal_2/views/soal_2_view.dart';
import '../modules/soal_3/bindings/soal_3_binding.dart';
import '../modules/soal_3/views/soal_3_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.HOME;

  static final routes = [
    GetPage(
      name: _Paths.SOAL_1,
      page: () => const Soal1View(),
      binding: Soal1Binding(),
    ),
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.SOAL_2,
      page: () => const Soal2View(),
      binding: Soal2Binding(),
    ),
    GetPage(
      name: _Paths.SOAL_3,
      page: () => const Soal3View(),
      binding: Soal3Binding(),
    ),
  ];
}
