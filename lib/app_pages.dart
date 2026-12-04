import 'package:get/get.dart';

import 'app_routes.dart';
import 'detail_item_page.dart';
import 'home_page.dart';
import 'list_item_binding.dart';
import 'list_item_page.dart';
import 'settings_binding.dart';
import 'settings_page.dart';

/// Semua halaman terdaftar sebagai route named di sini.
abstract class AppPages {
  static final pages = <GetPage>[
    GetPage(
      name: AppRoutes.home,
      page: () => const HomePage(),
      transition: Transition.fadeIn, // transisi 1
      transitionDuration: const Duration(milliseconds: 400),
    ),
    GetPage(
      name: AppRoutes.list,
      page: () => const ListItemPage(),
      binding: ListItemBinding(), // controller didaftarkan lewat Binding
      transition: Transition.rightToLeft, // transisi 2
      transitionDuration: const Duration(milliseconds: 400),
    ),
    GetPage(
      name: AppRoutes.detail,
      page: () => const DetailItemPage(),
      transition: Transition.zoom, // transisi 3
      transitionDuration: const Duration(milliseconds: 400),
    ),
    GetPage(
      name: AppRoutes.settings,
      page: () => const SettingsPage(),
      binding: SettingsBinding(),
      transition: Transition.downToUp, // transisi 4
      transitionDuration: const Duration(milliseconds: 400),
    ),
  ];
}
