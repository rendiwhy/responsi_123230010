import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/fav_controller.dart';

class FavSpellsPage extends StatelessWidget {
  FavSpellsPage({super.key});
  final FavController favC = Get.find<FavController>();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text('Favorite Spells')),
      body: Obx(() {
        if (favC.favSpells.isEmpty) {
          return const Center(child: Text('Tidak ada favorit.'));
        }
        return ListView.builder(
          itemCount: favC.favSpells.length,
          itemBuilder: (context, index) {
            final item = favC.favSpells[index];
            return ListTile(
              title: Text(item.spell),
              subtitle: Text(item.use),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () => favC.removeFavorite(item),
              ),
            );
          },
        );
      }),
    );
  }
}
