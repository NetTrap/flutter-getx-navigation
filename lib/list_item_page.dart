import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'list_item_controller.dart';

/// GetView otomatis menyediakan `controller` (Get.find) yang
/// didaftarkan lewat ListItemBinding, tanpa Get.put() manual.
class ListItemPage extends GetView<ListItemController> {
  const ListItemPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('List Item')),
      body: Obx(
        () => ListView.builder(
          itemCount: controller.items.length,
          itemBuilder: (context, index) {
            final item = controller.items[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: ListTile(
                leading: CircleAvatar(child: Text(item.name[0])),
                title: Text(item.name),
                subtitle: Text(
                  item.description,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => controller.openDetail(item),
              ),
            );
          },
        ),
      ),
    );
  }
}
