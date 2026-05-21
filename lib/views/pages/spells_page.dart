import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/api_controller.dart';
import '../../controllers/fav_controller.dart';
import '../../controllers/auth_controller.dart';

class SpellsPage extends StatelessWidget {
  SpellsPage({super.key});
  final ApiController apiC = Get.find<ApiController>();
  final FavController favC = Get.find<FavController>();
  final AuthController authC = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Spells Gallery'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () => Get.toNamed('/fav_spells'),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => authC.logout(),
          ),
        ],
      ),
      body: Obx(() {
        if (apiC.isLoadingSpells.value)
          return const Center(child: CircularProgressIndicator());
        return ListView.builder(
          itemCount: apiC.spells.length,
          itemBuilder: (context, index) {
            final spell = apiC.spells[index];
            return Obx(() {
              bool isFav = favC.isFavorite(spell.spell);
              return ListTile(
                title: Text(spell.spell),
                subtitle: Text(spell.use),
                trailing: IconButton(
                  icon: Icon(
                    isFav ? Icons.favorite : Icons.favorite_border,
                    color: Colors.red,
                  ),
                  onPressed: () => favC.toggleFavorite(spell),
                ),
              );
            });
          },
        );
      }),
    );
  }
}
