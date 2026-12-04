import 'package:get/get.dart';

import 'list_item_controller.dart';

/// Binding untuk halaman List Item.
/// Controller dibuat otomatis saat route dibuka dan dihapus saat ditutup,
/// tanpa Get.put() manual di halaman.
class ListItemBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ListItemController>(() => ListItemController());
  }
}
