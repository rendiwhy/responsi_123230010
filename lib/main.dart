import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/fav_spell.dart';
import 'controllers/auth_controller.dart';
import 'controllers/api_controller.dart';
import 'controllers/fav_controller.dart';

import 'views/pages/login_page.dart';
import 'views/pages/main_page.dart';
import 'views/pages/detail_book_page.dart';
import 'views/pages/fav_spells_page.dart';
import 'views/pages/profile_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(FavSpellAdapter());
  await Hive.openBox<FavSpell>('favBox');

  final authC = Get.put(AuthController());
  await authC.checkLoginStatus();

  Get.put(ApiController());
  Get.put(FavController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final authC = Get.find<AuthController>();

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Responsi Harry Potter',
      home: authC.isLoggedIn.value ? MainPage() : LoginPage(),
      getPages: [
        GetPage(name: '/login', page: () => LoginPage()),
        GetPage(name: '/main', page: () => MainPage()),
        GetPage(name: '/detail_book', page: () => DetailBookPage()),
        GetPage(name: '/fav_spells', page: () => FavSpellsPage()),
        GetPage(name: '/profile', page: () => ProfilePage()),
      ],
    );
  }
}
