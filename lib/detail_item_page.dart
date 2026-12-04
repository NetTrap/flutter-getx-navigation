import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'item_model.dart';

class DetailItemPage extends StatelessWidget {
  const DetailItemPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Data dikirim dari List Item lewat Get.toNamed(..., arguments: item).
    final args = Get.arguments;

    if (args is! Item) {
      return Scaffold(
        appBar: AppBar(title: const Text('Detail Item')),
        body: const Center(child: Text('Data item tidak ditemukan')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Item')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 48,
                child: Text(args.name[0], style: const TextStyle(fontSize: 36)),
              ),
            ),
            const SizedBox(height: 24),
            const Text('Nama', style: TextStyle(color: Colors.grey)),
            Text(
              args.name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Text('Deskripsi', style: TextStyle(color: Colors.grey)),
            Text(args.description, style: const TextStyle(fontSize: 16)),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Get.back(),
                child: const Text('Kembali'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
