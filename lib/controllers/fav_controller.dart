import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/material.dart';
import '../models/fav_spell.dart';
import '../models/spell.dart';
import 'auth_controller.dart';

class FavController extends GetxController {
  RxList<FavSpell> favSpells = <FavSpell>[].obs;
  late Box<FavSpell> favBox;
  final AuthController authC = Get.find<AuthController>();

  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  @override
  void onInit() {
    super.onInit();
    favBox = Hive.box<FavSpell>('favBox');
    _initNotifications();
    loadFavorites();
  }

  void _initNotifications() async {
    const AndroidInitializationSettings initSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const InitializationSettings initSettings = InitializationSettings(
      android: initSettingsAndroid,
    );

    await flutterLocalNotificationsPlugin.initialize(settings: initSettings);
  }

  Future<void> showNotification(String spellName) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          'channel_id',
          'Favorites',
          importance: Importance.max,
          priority: Priority.high,
          showWhen: false,
        );
    const NotificationDetails platformDetails = NotificationDetails(
      android: androidDetails,
    );

    await flutterLocalNotificationsPlugin.show(
      id: 0,
      title: 'Hapus Favorit',
      body: '$spellName berhasil dihapus dari favorit.',
      notificationDetails: platformDetails,
    );
  }

  void loadFavorites() {
    final currentUser = authC.currentUsername.value;
    favSpells.value = favBox.values
        .where((item) => item.username == currentUser)
        .toList();
  }

  bool isFavorite(String spellName) {
    return favSpells.any((item) => item.spell == spellName);
  }

  void toggleFavorite(Spell spell) {
    final currentUser = authC.currentUsername.value;
    int index = favSpells.indexWhere((item) => item.spell == spell.spell);

    if (index != -1) {
      removeFavorite(favSpells[index]);
    } else {
      final newFav = FavSpell(
        username: currentUser,
        spell: spell.spell,
        use: spell.use,
      );
      favBox.add(newFav);
      loadFavorites();
      Get.snackbar('Berhasil', '${spell.spell} ditambahkan ke favorit');
    }
  }

  void removeFavorite(FavSpell item) {
    final name = item.spell;
    item.delete();
    loadFavorites();

    showNotification(name);

    Get.snackbar(
      'Dihapus',
      '$name dihapus dari favorit.',
      backgroundColor: Colors.redAccent,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }
}
