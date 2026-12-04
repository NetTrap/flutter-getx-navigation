import 'package:get/get.dart';

import 'app_routes.dart';
import 'item_model.dart';

class ListItemController extends GetxController {
  final items = <Item>[].obs;

  @override
  void onInit() {
    super.onInit();
    items.assignAll(_dummyItems);
  }

  /// Pindah ke Detail Item sambil mengirim data item lewat arguments.
  void openDetail(Item item) {
    Get.toNamed(AppRoutes.detail, arguments: item);
  }
}

const List<Item> _dummyItems = [
  Item(
    name: 'Laptop',
    description: 'Perangkat komputer portabel untuk bekerja dan belajar.',
  ),
  Item(
    name: 'Smartphone',
    description: 'Telepon pintar dengan kamera dan akses internet.',
  ),
  Item(
    name: 'Headphone',
    description: 'Perangkat audio untuk mendengarkan musik dan rapat online.',
  ),
  Item(
    name: 'Keyboard',
    description: 'Perangkat input untuk mengetik dengan nyaman.',
  ),
  Item(
    name: 'Mouse',
    description: 'Perangkat penunjuk untuk mengendalikan kursor di layar.',
  ),
  Item(
    name: 'Monitor',
    description: 'Layar tambahan agar area kerja lebih luas.',
  ),
  Item(
    name: 'Tablet',
    description: 'Perangkat layar sentuh untuk membaca dan menggambar.',
  ),
  Item(
    name: 'Kamera',
    description: 'Alat untuk mengambil foto dan merekam video.',
  ),
];
